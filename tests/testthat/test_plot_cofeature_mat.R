context("Plot cofeatureR")

v1 <- c("RCOR1", "NCOR1", "LCOR", "RCOR1", "RCOR1", "RCOR1", "RCOR1")
v2 <- c("sampleA", "sampleC", "sampleB", "sampleC", "sampleA", "sampleC", "sampleC")
v3 <- c("Deletion", "Deletion", "SNV", "Rearrangement", "SNV", "Rearrangement", "SNV")
v4 <- c(0.05, 0.5, 0.25, 0.01, 0.03, 0.24, 0.89)
v5 <- c(1, 2, 1, 1, 2, 2, 1)
feature.order <- c("RCOR1", "NCOR1", "LCOR")
sample.id.order <- c("sampleA", "sampleB", "sampleC")
in.df <- dplyr::data_frame(feature = v1, sampleID = v2, type = v3, 
  p_value = -log10(v4), dir_flag = v5)
fill.colors <- c("Deletion" = "Blue", "Rearrangement" = "Green", "SNV" = "Red")

test_that("plot_cofeature_mat correctly adds tile borders", {
  border_cols <- c("black", "blue", "green")
  for (cur_border_col in border_cols) {
    cur_plot <- plot_cofeature_mat(in.df, tile.col = cur_border_col)
    expect_equal(
      cur_plot$layers[[1]]$aes_params$colour, cur_border_col,
      info = paste("Setting tile border color to", cur_border_col)
    )
  }

  border_size <- c(1:10)
  for (cur_border_size in border_size) {
    cur_plot <- plot_cofeature_mat(in.df, tile.border.size = cur_border_size)
    expect_equal(
cur_plot$layers
cur_plot$layers[[1]]$aes_params
      cur_plot$layers[[1]]$aes_params$size, cur_border_size,
      info = paste("Setting tile border color to", cur_border_size)
    )
  }
})
