From: "Alejandro Sanchez Medina" <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixpkgs manual: add an alternative example in stdenv-separateDebugInfo
Date: Thu, 28 Sep 2023 16:59:18 +0000
Message-ID: <257861.patch.5b276d39201d@nixpkgs.nixlore.dev>
In-Reply-To: <257861@nixpkgs.nixlore.dev>
References: <257861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257861/commits/5b276d39201d974d9366c1df184858d44a5ba0cc
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change gets rid of the indirect reference to `nix-env -i` usage
and shows how to achieve the same goal with a shell expression.
---
 doc/stdenv/stdenv.chapter.md | 42 +++++++++++++++++++++++++++++++-----
 1 file changed, 37 insertions(+), 5 deletions(-)

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 08ee0e349d02..b76d4be709bd 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -991,13 +991,45 @@ Hook executed at the end of the fixup phase.
 
 If set to `true`, the standard environment will enable debug information in C/C++ builds. After installation, the debug information will be separated from the executables and stored in the output named `debug`. (This output is enabled automatically; you don’t need to set the `outputs` attribute explicitly.) To be precise, the debug information is stored in `debug/lib/debug/.build-id/XX/YYYY…`, where \<XXYYYY…\> is the \<build ID\> of the binary — a SHA-1 hash of the contents of the binary. Debuggers like GDB use the build ID to look up the separated debug information.
 
-For example, with GDB, you can add
+For example, to make GDB able to find debug information for the `socat` package and its dependencies, you can use the following
+`shell.nix`:
+
+```.nix
+let
+  pkgs = import ./. {
+    config = {};
+    overlays = [
+      (final: prev: {
+        ncurses = prev.ncurses.overrideAttrs { separateDebugInfo = true; };
+        readline = prev.readline.overrideAttrs { separateDebugInfo = true; };
+      })
+    ];
+  };
 
-```
-set debug-file-directory ~/.nix-profile/lib/debug
-```
+  myDebugInfoDirs = pkgs.symlinkJoin {
+    name = "myDebugInfoDirs";
+    paths = [
+      pkgs.glibc.debug
+      pkgs.ncurses.debug
+      pkgs.openssl.debug
+      pkgs.readline.debug
+    ];
+  };
+in
+  pkgs.mkShell {
 
-to `~/.gdbinit`. GDB will then be able to find debug information installed via `nix-env -i`.
+    NIX_DEBUG_INFO_DIRS = "${pkgs.lib.getLib myDebugInfoDirs}/lib/debug";
+
+    packages = [
+      pkgs.gdb
+      pkgs.socat
+    ];
+
+    shellHook = ''
+      ${pkgs.lib.getBin pkgs.gdb}/bin/gdb ${pkgs.lib.getBin pkgs.socat}/bin/socat
+    '';
+  }
+```
 
 ### The installCheck phase {#ssec-installCheck-phase}
 
