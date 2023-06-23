From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codelite: init at 17.3.0
Date: Fri, 23 Jun 2023 04:48:03 +0000
Message-ID: <239290.patch.74cc59510419@nixpkgs.nixlore.dev>
In-Reply-To: <239290@nixpkgs.nixlore.dev>
References: <239290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239290/commits/74cc59510419bd9a3bb578fa8ef4d35d0c1b00bd
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../codelite/ctags-disable-static.patch       | 14 ++++
 .../applications/editors/codelite/default.nix | 84 +++++++++++++++++++
 .../codelite/gtk-version-detection.patch      | 12 +++
 pkgs/top-level/all-packages.nix               |  4 +
 4 files changed, 114 insertions(+)
 create mode 100644 pkgs/applications/editors/codelite/ctags-disable-static.patch
 create mode 100644 pkgs/applications/editors/codelite/default.nix
 create mode 100644 pkgs/applications/editors/codelite/gtk-version-detection.patch

diff --git a/pkgs/applications/editors/codelite/ctags-disable-static.patch b/pkgs/applications/editors/codelite/ctags-disable-static.patch
new file mode 100644
index 000000000000..1f1ba16e660c
--- /dev/null
+++ b/pkgs/applications/editors/codelite/ctags-disable-static.patch
@@ -0,0 +1,14 @@
+diff --git a/ctags/CMakeLists.txt b/ctags/CMakeLists.txt
+index a9712b1c2..dc75f7964 100644
+--- a/ctags/CMakeLists.txt
++++ b/ctags/CMakeLists.txt
+@@ -18,9 +18,6 @@ option(DISABLE_INTERNAL_SORT "Use external sort" ON)
+ option(DISABLE_ICONV "Disable iconv" OFF)
+ option(DISABLE_YAML "Disable yaml" OFF)
+ 
+-if(UNIX AND NOT APPLE)
+-  set(LIBS -static)
+-endif()
+ 
+ set(XML_SRCS ${CMAKE_CURRENT_LIST_DIR}/parsers/maven2.c
+              ${CMAKE_CURRENT_LIST_DIR}/parsers/dbusintrospect.c
diff --git a/pkgs/applications/editors/codelite/default.nix b/pkgs/applications/editors/codelite/default.nix
new file mode 100644
index 000000000000..ace3207ceb81
--- /dev/null
+++ b/pkgs/applications/editors/codelite/default.nix
@@ -0,0 +1,84 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, which
+, wrapGAppsHook
+, harfbuzz
+, hunspell
+, libssh
+, libuchardet
+, openssh
+, pcre2
+, python3
+, sqlite
+, wxGTK
+, zlib
+}:
+let
+  runtimeDeps = [
+    # for codelite-remote plugin
+    openssh
+  ];
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "codelite";
+  version = "17.3.0";
+
+  src = fetchFromGitHub {
+    owner = "eranif";
+    repo = finalAttrs.pname;
+    rev = finalAttrs.version;
+    sha256 = "1SX5NT3/ngnK6WeZmNiP/RbPG5qbI88qjm0gBZyA6wg=";
+    fetchSubmodules = true;
+  };
+
+  patches = [
+    # Fix GTK version detection that doesn't account for platform prefix when cross-compiling
+    ./gtk-version-detection.patch
+    # Don't build ctags as static library, needs static libc
+    ./ctags-disable-static.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace "/usr/include/harfbuzz" "${lib.getDev harfbuzz}/include/harfbuzz"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    which # needed to detect wx-config
+    wrapGAppsHook
+    wxGTK # wx-config
+  ];
+
+  buildInputs = [
+    harfbuzz
+    hunspell
+    libssh
+    libuchardet
+    pcre2
+    python3 # needed for codelite_open_helper.py
+    sqlite
+    wxGTK
+    zlib
+  ];
+
+  hardeningDisable = [ "format" "fortify" ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      # Runtime dependencies
+      --prefix PATH : "${lib.makeBinPath runtimeDeps}"
+    )
+  '';
+
+  meta = with lib; {
+    description = "Multi purpose IDE specialized in C/C++/Rust/Python/PHP and Node.js";
+    homepage = "https://codelite.org";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ emilytrau ];
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/applications/editors/codelite/gtk-version-detection.patch b/pkgs/applications/editors/codelite/gtk-version-detection.patch
new file mode 100644
index 000000000000..50d15f559f3a
--- /dev/null
+++ b/pkgs/applications/editors/codelite/gtk-version-detection.patch
@@ -0,0 +1,12 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 39bf47fcf..be3e49034 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -235,6 +235,7 @@ if(UNIX AND NOT MINGW)
+             COMMAND ${WX_TOOL} --selected_config
+             OUTPUT_VARIABLE WX_GTK_VERSION
+             OUTPUT_STRIP_TRAILING_WHITESPACE)
++        string(REGEX MATCH "gtk." WX_GTK_VERSION "${WX_GTK_VERSION}")
+         string(SUBSTRING "${WX_GTK_VERSION}" "3" "1" GTK_VERSION)
+         message("-- gtk version is: ${GTK_VERSION}")
+     endif()
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 77742af33997..a5175b298206 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30101,6 +30101,10 @@ with pkgs;
   codeblocks = callPackage ../applications/editors/codeblocks { };
   codeblocksFull = codeblocks.override { contribPlugins = true; };
 
+  codelite = callPackage ../applications/editors/codelite {
+    wxGTK = wxGTK32;
+  };
+
   cudatext-qt = callPackage ../applications/editors/cudatext { widgetset = "qt5"; };
   cudatext-gtk = callPackage ../applications/editors/cudatext { widgetset = "gtk2"; };
   cudatext = cudatext-qt;
