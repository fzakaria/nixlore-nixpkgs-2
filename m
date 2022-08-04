From: "Goetz" <goetz-dev@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Seperate quarto fix and pandoc installation
Date: Thu, 04 Aug 2022 21:04:35 +0000
Message-ID: <185154.patch.bb9fcc09880a@nixpkgs.nixlore.dev>
In-Reply-To: <185154@nixpkgs.nixlore.dev>
References: <185154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185154/commits/bb9fcc09880a1f70d0c23f24483b7baa9d8119ac
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/rstudio/default.nix |  1 +
 .../rstudio/do-not-install-pandoc.patch       | 13 +++++++++++++
 .../remove-quarto-from-generator.patch        | 19 +++++++++++--------
 3 files changed, 25 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/editors/rstudio/do-not-install-pandoc.patch

diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
index c433e7ee6d86..50f69300aa04 100644
--- a/pkgs/applications/editors/rstudio/default.nix
+++ b/pkgs/applications/editors/rstudio/default.nix
@@ -130,6 +130,7 @@ in
       ./fix-resources-path.patch
       ./pandoc-nix-path.patch
       ./remove-quarto-from-generator.patch
+      ./do-not-install-pandoc.patch
     ];
 
     postPatch = ''
diff --git a/pkgs/applications/editors/rstudio/do-not-install-pandoc.patch b/pkgs/applications/editors/rstudio/do-not-install-pandoc.patch
new file mode 100644
index 000000000000..25bfb2b1e8f4
--- /dev/null
+++ b/pkgs/applications/editors/rstudio/do-not-install-pandoc.patch
@@ -0,0 +1,13 @@
+--- a/src/cpp/session/CMakeLists.txt
++++ b/src/cpp/session/CMakeLists.txt
+@@ -60,8 +60,7 @@
+ 
+ # validate our dependencies exist
+ foreach(VAR RSTUDIO_DEPENDENCIES_DICTIONARIES_DIR
+-            RSTUDIO_DEPENDENCIES_MATHJAX_DIR
+-            RSTUDIO_DEPENDENCIES_PANDOC_DIR)
++            RSTUDIO_DEPENDENCIES_MATHJAX_DIR)
+ 
+    # validate existence
+    if(NOT EXISTS "${${VAR}}")
+
diff --git a/pkgs/applications/editors/rstudio/remove-quarto-from-generator.patch b/pkgs/applications/editors/rstudio/remove-quarto-from-generator.patch
index b615d4f41962..1c28bbada6da 100644
--- a/pkgs/applications/editors/rstudio/remove-quarto-from-generator.patch
+++ b/pkgs/applications/editors/rstudio/remove-quarto-from-generator.patch
@@ -1,19 +1,22 @@
 --- a/src/cpp/session/CMakeLists.txt
 +++ b/src/cpp/session/CMakeLists.txt
-@@ -45,8 +45,6 @@
+@@ -43,12 +43,6 @@
+       set(RSTUDIO_DEPENDENCIES_MATHJAX_DIR "${RSTUDIO_DEPENDENCIES_DIR}/mathjax-27")
+    endif()
  
-    if(EXISTS "${RSTUDIO_TOOLS_ROOT}/quarto")
-       set(RSTUDIO_DEPENDENCIES_QUARTO_DIR "${RSTUDIO_TOOLS_ROOT}/quarto")
+-   if(EXISTS "${RSTUDIO_TOOLS_ROOT}/quarto")
+-      set(RSTUDIO_DEPENDENCIES_QUARTO_DIR "${RSTUDIO_TOOLS_ROOT}/quarto")
 -   else()
 -      set(RSTUDIO_DEPENDENCIES_QUARTO_DIR "${RSTUDIO_DEPENDENCIES_DIR}/quarto")
-    endif()
- 
+-   endif()
+-
  endif()
-@@ -66,15 +64,7 @@
  
+ 
+@@ -67,14 +61,7 @@
  # validate our dependencies exist
  foreach(VAR RSTUDIO_DEPENDENCIES_DICTIONARIES_DIR
--            RSTUDIO_DEPENDENCIES_MATHJAX_DIR
+             RSTUDIO_DEPENDENCIES_MATHJAX_DIR
 -            RSTUDIO_DEPENDENCIES_PANDOC_DIR
 -            RSTUDIO_DEPENDENCIES_QUARTO_DIR)
 -
@@ -22,7 +25,7 @@
 -   if("${VAR}" STREQUAL "RSTUDIO_DEPENDENCIES_QUARTO_DIR" AND NOT QUARTO_ENABLED)
 -      continue()
 -   endif()
-+            RSTUDIO_DEPENDENCIES_MATHJAX_DIR)
++            RSTUDIO_DEPENDENCIES_PANDOC_DIR)
  
     # validate existence
     if(NOT EXISTS "${${VAR}}")
