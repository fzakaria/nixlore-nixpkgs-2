From: "Goetz" <goetz-dev@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Remove Quarto patch
Date: Fri, 17 Jun 2022 15:02:53 +0000
Message-ID: <178033.patch.8b26bbf69a06@nixpkgs.nixlore.dev>
In-Reply-To: <178033@nixpkgs.nixlore.dev>
References: <178033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178033/commits/8b26bbf69a064397e5bda5d71d580f98629643bf
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow review in
https://github.com/NixOS/nixpkgs/pull/177021#pullrequestreview-1007625773

(cherry picked from commit c758d73537a0eb256f5b069dbd3200cef75c3b76)
---
 pkgs/applications/editors/rstudio/default.nix |  2 +-
 .../editors/rstudio/disable-quarto.patch      | 22 -------------------
 2 files changed, 1 insertion(+), 23 deletions(-)
 delete mode 100644 pkgs/applications/editors/rstudio/disable-quarto.patch

diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
index 0027da6e5090..9bab7e2ce715 100644
--- a/pkgs/applications/editors/rstudio/default.nix
+++ b/pkgs/applications/editors/rstudio/default.nix
@@ -115,6 +115,7 @@ in
       "-DRSTUDIO_USE_SYSTEM_SOCI=ON"
       "-DRSTUDIO_USE_SYSTEM_BOOST=ON"
       "-DRSTUDIO_USE_SYSTEM_YAML_CPP=ON"
+      "-DQUARTO_ENABLED=FALSE"
       "-DPANDOC_VERSION=${pandoc.version}"
       "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}/lib/rstudio"
     ] ++ lib.optional (!server) [
@@ -126,7 +127,6 @@ in
       ./r-location.patch
       ./clang-location.patch
       ./use-system-node.patch
-      ./disable-quarto.patch
       ./fix-resources-path.patch
     ];
 
diff --git a/pkgs/applications/editors/rstudio/disable-quarto.patch b/pkgs/applications/editors/rstudio/disable-quarto.patch
deleted file mode 100644
index 6708631f8a7f..000000000000
--- a/pkgs/applications/editors/rstudio/disable-quarto.patch
+++ /dev/null
@@ -1,22 +0,0 @@
---- a/CMakeGlobals.txt
-+++ b/CMakeGlobals.txt
-@@ -216,16 +216,8 @@
- # pandoc version
- set(PANDOC_VERSION "2.16.2" CACHE INTERNAL "Pandoc version")
-
--# quarto support
--if(LINUX AND UNAME_M STREQUAL aarch64)
--   # disabled on linux aarch64
--   message(STATUS "quarto does not yet support aarch64 builds of Linux; disabling quarto")
--   set(QUARTO_ENABLED FALSE CACHE INTERNAL "")
--else()
--   # enable by default
--   set(QUARTO_ENABLED TRUE CACHE INTERNAL "")
--   add_definitions(-DQUARTO_ENABLED)
--endif()
-+message(STATUS "disabling quarto")
-+set(QUARTO_ENABLED FALSE CACHE INTERNAL "")
-
- # install freedesktop integration files if we are installing into /usr
- if(NOT DEFINED RSTUDIO_INSTALL_FREEDESKTOP)
-
