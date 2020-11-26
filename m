From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] WIP doc-md: nixpkgs manual in markdown
Date: Thu, 26 Nov 2020 14:06:20 +0000
Message-ID: <105036.patch.0e02afeb59f3@nixpkgs.nixlore.dev>
In-Reply-To: <105036@nixpkgs.nixlore.dev>
References: <105036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105036/commits/0e02afeb59f35220237e816cc824465ed3aca9c7
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc-md/.gitignore  |   1 +
 doc-md/_config.yml |  28 +++++
 doc-md/default.nix |  94 +++++++++++++++
 doc-md/toc.nix     | 279 +++++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 402 insertions(+)
 create mode 100644 doc-md/.gitignore
 create mode 100644 doc-md/_config.yml
 create mode 100644 doc-md/default.nix
 create mode 100644 doc-md/toc.nix

diff --git a/doc-md/.gitignore b/doc-md/.gitignore
new file mode 100644
index 000000000000..e35d8850c968
--- /dev/null
+++ b/doc-md/.gitignore
@@ -0,0 +1 @@
+_build
diff --git a/doc-md/_config.yml b/doc-md/_config.yml
new file mode 100644
index 000000000000..9845db5d7e69
--- /dev/null
+++ b/doc-md/_config.yml
@@ -0,0 +1,28 @@
+# Book settings
+# Learn more at https://jupyterbook.org/customize/config.html
+
+title: "Nixpkgs Manual"
+author: "Nixpkgs contributors"
+logo: logo.svg
+
+# Force re-execution of notebooks on each build.
+# See https://jupyterbook.org/content/execute.html
+execute:
+  execute_notebooks: "off"
+
+# Define the name of the latex output file for PDF builds
+latex:
+  latex_documents:
+    targetname: book.tex
+
+# Information about where the book exists on the web
+repository:
+  url: https://github.com/NixOS/nixpkgs  # Online location of your book
+  path_to_book: doc-md  # Optional path to your book, relative to the repository root
+  branch: master  # Which branch of the repository should be used when creating links (optional)
+
+# Add GitHub buttons to your book
+# See https://jupyterbook.org/customize/config.html#add-a-link-to-your-repository
+html:
+  use_issues_button: true
+  use_repository_button: true
diff --git a/doc-md/default.nix b/doc-md/default.nix
new file mode 100644
index 000000000000..43feacda670e
--- /dev/null
+++ b/doc-md/default.nix
@@ -0,0 +1,94 @@
+{ pkgs ? (import ./.. { })
+}:
+
+with pkgs;
+
+let
+  toc = import ./toc.nix;
+
+  # Some files get included in the build directory, but are
+  # only needed when doing the old docbook build.
+  unusedFiles = [
+    "doc-support/parameters.xml"
+    "manual.xml"
+    "release-notes.xml" # Not used at all, should be removed
+  ];
+
+  # Take the source tree from the old docs, convert everything to .md
+  # Temporary solution.
+  mdInput = stdenv.mkDerivation {
+    name = "nixpkgs-manual-md-input";
+    src = ../doc;
+    nativeBuildInputs = [
+      pandoc
+    ];
+
+    buildPhase = ''
+      for file in "${lib.concatStringsSep " " unusedFiles}"; do
+        echo "Removing $file"
+        rm $file
+      done
+    '';
+
+    installPhase = ''
+      mkdir -p $out
+      # Convert Docbook to CommonMark
+      for file in `find . -name "*.xml"`; do
+        newfile="$out/''${file%.*}.md"
+        echo "Converting $file to $newfile"
+        mkdir -p "$out/$(dirname $file)"
+        pandoc --from docbook --to commonmark "$file" -o "$newfile"
+      done
+      # Copy existing CommonMark files
+      for file in `find . -name "*.md"`; do
+        bname="$(basename $file)"
+        # Remove section/chapter parts
+        newfile="$out/$(dirname $file)/''${bname%%.*}.md"
+        echo "Moving $file to $newfile"
+        mkdir -p "$out/$(dirname $file)"
+        cp "$file" "$newfile"
+      done
+    '';
+  };
+
+  logo = fetchurl {
+    url = "https://raw.githubusercontent.com/NixOS/nixos-homepage/053ef7b456d1333197b08bcb36700249d3291e55/logo/nixos-hex.svg";
+    sha256 = "RIsQdOGgtgX3EngW4g6r/yEcYaNd9j9PFYJNxK3B1R8=";
+  };
+
+  # Build the manual
+  manual = let
+    tocForManual = builtins.toFile "toc.json" (builtins.toJSON toc);
+  in callPackage (
+    { stdenv
+    , python3
+    }:
+
+    stdenv.mkDerivation {
+      name = "nixpkgs-manual";
+
+      src = ./.;
+
+      nativeBuildInputs = [
+        python3.pkgs.jupyter-book
+      ];
+
+      buildPhase = ''
+        ln -s ${mdInput} doc
+        cp ${tocForManual} _toc.yml
+        cp ${logo} logo.svg
+        jupyter-book build -n --keep-going .
+      '';
+
+      installPhase = ''
+        mkdir -p $out/share/doc/nixpkgs-manual
+        mv -T _build/html $out/share/doc/nixpkgs-manual
+      '';
+
+      passthru = {
+        inherit logo mdInput toc;
+      };
+    }
+  ) { };
+
+in manual
diff --git a/doc-md/toc.nix b/doc-md/toc.nix
new file mode 100644
index 000000000000..8b4ffd39bf15
--- /dev/null
+++ b/doc-md/toc.nix
@@ -0,0 +1,279 @@
+# Table of contents
+#
+# This file is `_toc.yml` but in Nix.
+# https://jupyterbook.org/customize/toc.html
+#
+[
+  {
+    file = "doc/preface.md";
+  }
+  {
+    part = "Using Nixpkgs";
+    chapters = [
+      {
+        file = "doc/using/configuration.md";
+      }
+      {
+        file = "doc/using/overlays.md";
+      }
+      {
+        file = "doc/using/overrides.md";
+      }
+      {
+        file = "doc/functions.md";
+        sections = [
+          {
+            file = "doc/functions/debug";
+          }
+          {
+            file = "doc/functions/generators";
+          }
+          {
+            file = "doc/functions/library";
+            sections = [
+              {
+                file = "doc/functions/library/asserts";
+              }
+              {
+                file = "doc/functions/library/attrsets";
+              }
+            ];
+          }
+          {
+            file = "doc/functions/nix-gitignore";
+          }
+          {
+            file = "doc/functions/prefer-remote-fetch";
+          }
+        ];
+      }
+    ];
+  }
+  {
+    part = "Standard environment";
+    chapters = [
+      {
+        file = "doc/stdenv/stdenv.md";
+      }
+      {
+        file = "doc/stdenv/meta.md";
+      }
+      {
+        file = "doc/stdenv/multiple-output.md";
+      }
+      {
+        file = "doc/stdenv/cross-compilation.md";
+      }
+      {
+        file = "doc/stdenv/platform-notes.md";
+      }
+    ];
+  }
+  {
+    part = "Builders";
+    chapters = [
+      {
+        file = "doc/builders/fetchers.md";
+      }
+      {
+        file = "doc/builders/trivial-builders.md";
+      }
+      {
+        file = "doc/builders/special.md";
+        sections = [
+          {
+            file = "doc/builders/special/fhs-environments";
+          }
+          {
+            file = "doc/builders/special/mkshell";
+          }
+        ];
+      }
+      {
+        file = "doc/builders/images.md";
+        sections = [
+          {
+            file = "doc/builders/images/appimagetools";
+          }
+          {
+            file = "doc/builders/images/dockertools";
+          }
+          {
+            file = "doc/builders/images/ocitools";
+          }
+          {
+            file = "doc/builders/images/snaptools";
+          }
+        ];
+      }
+      {
+        file = "doc/languages-frameworks/index.md";
+        sections = [
+          {
+            file = "doc/languages-frameworks/agda";
+          }
+          {
+            file = "doc/languages-frameworks/android";
+          }
+          {
+            file = "doc/languages-frameworks/beam";
+          }
+          {
+            file = "doc/languages-frameworks/bower";
+          }
+          {
+            file = "doc/languages-frameworks/coq";
+          }
+          {
+            file = "doc/languages-frameworks/crystal";
+          }
+          {
+            file = "doc/languages-frameworks/dotnet";
+          }
+          {
+            file = "doc/languages-frameworks/emscripten";
+          }
+          {
+            file = "doc/languages-frameworks/gnome";
+          }
+          {
+            file = "doc/languages-frameworks/go";
+          }
+          {
+            file = "doc/languages-frameworks/haskell";
+          }
+          {
+            file = "doc/languages-frameworks/idris";
+          }
+          {
+            file = "doc/languages-frameworks/ios";
+          }
+          {
+            file = "doc/languages-frameworks/java";
+          }
+          {
+            file = "doc/languages-frameworks/lua";
+          }
+          {
+            file = "doc/languages-frameworks/maven";
+          }
+          {
+            file = "doc/languages-frameworks/node";
+          }
+          {
+            file = "doc/languages-frameworks/ocaml";
+          }
+          {
+            file = "doc/languages-frameworks/perl";
+          }
+          {
+            file = "doc/languages-frameworks/php";
+          }
+          {
+            file = "doc/languages-frameworks/python";
+          }
+          {
+            file = "doc/languages-frameworks/qt";
+          }
+          {
+            file = "doc/languages-frameworks/r";
+          }
+          {
+            file = "doc/languages-frameworks/ruby";
+          }
+          {
+            file = "doc/languages-frameworks/rust";
+          }
+          {
+            file = "doc/languages-frameworks/texlive";
+          }
+          {
+            file = "doc/languages-frameworks/titanium";
+          }
+          {
+            file = "doc/languages-frameworks/vim";
+          }
+        ];
+      }
+      {
+        file = "doc/builders/packages/index.md";
+        sections = [
+          {
+            file = "doc/builders/packages/cataclysm-dda";
+          }
+          {
+            file = "doc/builders/packages/citrix";
+          }
+          {
+            file = "doc/builders/packages/dlib";
+          }
+          {
+            file = "doc/builders/packages/eclipse";
+          }
+          {
+            file = "doc/builders/packages/elm";
+          }
+          {
+            file = "doc/builders/packages/emacs";
+          }
+          {
+            file = "doc/builders/packages/ibus";
+          }
+          {
+            file = "doc/builders/packages/kakoune";
+          }
+          {
+            file = "doc/builders/packages/linux";
+          }
+          {
+            file = "doc/builders/packages/locales";
+          }
+          {
+            file = "doc/builders/packages/nginx";
+          }
+          {
+            file = "doc/builders/packages/opengl";
+          }
+          {
+            file = "doc/builders/packages/shell-helpers";
+          }
+          {
+            file = "doc/builders/packages/steam";
+          }
+          {
+            file = "doc/builders/packages/unfree";
+          }
+          {
+            file = "doc/builders/packages/urxvt";
+          }
+          {
+            file = "doc/builders/packages/weechat";
+          }
+          {
+            file = "doc/builders/packages/xorg";
+          }
+        ];
+      }
+    ];
+  }
+  {
+    part = "Contributing to Nixpkgs";
+    chapters = [
+      {
+        file = "doc/contributing/quick-start";
+      }
+      {
+        file = "doc/contributing/coding-conventions";
+      }
+      {
+        file = "doc/contributing/submitting-changes";
+      }
+      {
+        file = "doc/contributing/reviewing-contributions";
+      }
+      {
+        file = "doc/contributing/contributing-to-documentation";
+      }
+    ];
+  }
+]
