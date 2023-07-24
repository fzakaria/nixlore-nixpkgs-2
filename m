From: "nviets" <nathan.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] Almost build. Working through quarto issues
Date: Mon, 24 Jul 2023 23:51:15 +0000
Message-ID: <245269.patch.c6474277afd2@nixpkgs.nixlore.dev>
In-Reply-To: <245269@nixpkgs.nixlore.dev>
References: <245269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245269/commits/c6474277afd279d4cfbea6308f15ca930fa14c4a
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/rstudio/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
index 6616a4597a1c..4d9b3651c658 100644
--- a/pkgs/applications/editors/rstudio/default.nix
+++ b/pkgs/applications/editors/rstudio/default.nix
@@ -137,9 +137,9 @@ in
     patches = [
       ./r-location.patch
       ./clang-location.patch
-      #./use-system-node.patch
+      ./use-system-node.patch
       ./fix-resources-path.patch
-      #./pandoc-nix-path.patch
+      ./pandoc-nix-path.patch
       #./remove-quarto-from-generator.patch
       ./do-not-install-pandoc.patch
     ];
@@ -147,11 +147,11 @@ in
     postPatch = ''
       substituteInPlace src/cpp/core/r_util/REnvironmentPosix.cpp --replace '@R@' ${R}
 
-#      substituteInPlace src/cpp/CMakeLists.txt \
-#        --replace 'SOCI_LIBRARY_DIR "/usr/lib"' 'SOCI_LIBRARY_DIR "${soci}/lib"'
+      substituteInPlace src/cpp/CMakeLists.txt \
+        --replace 'SOCI_LIBRARY_DIR "/usr/lib"' 'SOCI_LIBRARY_DIR "${soci}/lib"'
 
       substituteInPlace src/gwt/build.xml \
-        --replace '../../dependencies/common/node/$\{node.version}' ${nodejs} \
+        --replace '@node@' ${nodejs} \
         --replace './lib/quarto' ${quartoSrc}
 
       substituteInPlace src/cpp/core/libclang/LibClang.cpp \
