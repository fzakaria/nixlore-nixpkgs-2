From: "Phil Dyer" <phildyer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] r-modules: autoset bioconductor ver to match R ver
Date: Mon, 10 May 2021 01:56:21 +0000
Message-ID: <122408.patch.64d9cacb99d4@nixpkgs.nixlore.dev>
In-Reply-To: <122408@nixpkgs.nixlore.dev>
References: <122408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122408/commits/64d9cacb99d43e79c464c297760d37d46c9ae095
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BioConductor releases are tied to specific R releases.

Updating the package set now automatically selects the
correct version of bioconductor to match the current version of
R.

Also update language documentation.
---
 doc/languages-frameworks/r.section.md           | 17 ++++++++++-------
 .../development/r-modules/generate-r-packages.R |  8 +++++---
 pkgs/development/r-modules/generate-shell.nix   |  1 +
 3 files changed, 16 insertions(+), 10 deletions(-)

diff --git a/doc/languages-frameworks/r.section.md b/doc/languages-frameworks/r.section.md
index c420d112c91e..4e218074c73a 100644
--- a/doc/languages-frameworks/r.section.md
+++ b/doc/languages-frameworks/r.section.md
@@ -99,20 +99,23 @@ re-enter the shell.
 nix-shell generate-shell.nix
 
 Rscript generate-r-packages.R cran  > cran-packages.nix.new
-mv cran-packages.nix.new cran-packages.nix
-
 Rscript generate-r-packages.R bioc  > bioc-packages.nix.new
-mv bioc-packages.nix.new bioc-packages.nix
-
 Rscript generate-r-packages.R bioc-annotation > bioc-annotation-packages.nix.new
-mv bioc-annotation-packages.nix.new bioc-annotation-packages.nix
-
 Rscript generate-r-packages.R bioc-experiment > bioc-experiment-packages.nix.new
+
+sleep 1
+
+mv cran-packages.nix.new cran-packages.nix
+mv bioc-packages.nix.new bioc-packages.nix
+mv bioc-annotation-packages.nix.new bioc-annotation-packages.nix
 mv bioc-experiment-packages.nix.new bioc-experiment-packages.nix
 ```
 
-`generate-r-packages.R <repo>` reads  `<repo>-packages.nix`, therefor the renaming.
+`generate-r-packages.R <repo>` reads  `<repo>-packages.nix`, therefor the renaming, but sometimes a delay is needed for the OS to release locks on the new file. 
+
+If `nix-shell generate-shell.nix` is causing a large number of packages to rebuild from source and taking too long, then any environment with both `R` and `nix-hash` should work as a substitute, as long as the packages `data.table`, `parallel` and `BiocManager` are installed and the `R` version matches master.
 
+If some packages will not evaluate because the `sha256` field is empty, delete the entries and re-run the script above.
 
 ## Testing if the Nix-expression could be evaluated
 
diff --git a/pkgs/development/r-modules/generate-r-packages.R b/pkgs/development/r-modules/generate-r-packages.R
index 510eccd3f40a..43a106a55045 100755
--- a/pkgs/development/r-modules/generate-r-packages.R
+++ b/pkgs/development/r-modules/generate-r-packages.R
@@ -1,9 +1,11 @@
 #!/usr/bin/env Rscript
 library(data.table)
 library(parallel)
+library(BiocManager)
 cl <- makeCluster(10)
 
-biocVersion <- 3.11
+biocVersion <- BiocManager:::.version_map()
+biocVersion <-  as.numeric(as.character(max(biocVersion[biocVersion$R == getRversion()[, 1:2], "Bioc"])))
 snapshotDate <- Sys.Date()-1
 
 mirrorUrls <- list( bioc=paste0("http://bioconductor.statistik.tu-dortmund.de/packages/", biocVersion, "/bioc/src/contrib/")
@@ -72,8 +74,8 @@ pkgs <- as.data.table(available.packages(mirrorUrl, filters=c("R_version", "OS_t
 pkgs <- pkgs[order(Package)]
 
 write(paste("updating", mirrorType, "packages"), stderr())
-pkgs$sha256 <- parApply(cl, pkgs, 1, function(p) nixPrefetch(p[1], p[2]))
-nix <- apply(pkgs, 1, function(p) formatPackage(p[1], p[2], p[18], p[4], p[5], p[6]))
+pkgs$sha256 <- parApply(cl, pkgs, 1, function(p) as.character(nixPrefetch(p[1], p[2])))
+nix <- apply(pkgs, 1, function(p) formatPackage(p[[1]], p[[2]], p[[18]], p[[4]], p[[5]], p[[6]]))
 write("done", stderr())
 
 cat("# This file is generated from generate-r-packages.R. DO NOT EDIT.\n")
diff --git a/pkgs/development/r-modules/generate-shell.nix b/pkgs/development/r-modules/generate-shell.nix
index beb378275087..9719a61f4427 100644
--- a/pkgs/development/r-modules/generate-shell.nix
+++ b/pkgs/development/r-modules/generate-shell.nix
@@ -12,6 +12,7 @@ stdenv.mkDerivation {
       packages = with rPackages; [
         data_table
         parallel
+        BiocManager
       ];
     })
   ];
