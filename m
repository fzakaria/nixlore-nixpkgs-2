From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tecoc: refactor
Date: Fri, 02 Jun 2023 01:21:26 +0000
Message-ID: <235504.patch.283b7bb7eceb@nixpkgs.nixlore.dev>
In-Reply-To: <235504@nixpkgs.nixlore.dev>
References: <235504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235504/commits/283b7bb7eceb403f7c523fad5f54631bf7b52e7d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because I want to test this!

(cherry picked from commit a323e083c8c71a018fda346f77881b8805145a65)
---
 pkgs/applications/editors/tecoc/default.nix | 82 ++-------------------
 pkgs/applications/editors/tecoc/generic.nix | 49 ++++++++++++
 pkgs/applications/editors/tecoc/sources.nix | 46 ++++++++++++
 3 files changed, 102 insertions(+), 75 deletions(-)
 create mode 100644 pkgs/applications/editors/tecoc/generic.nix
 create mode 100644 pkgs/applications/editors/tecoc/sources.nix

diff --git a/pkgs/applications/editors/tecoc/default.nix b/pkgs/applications/editors/tecoc/default.nix
index 94889a13ef6d..fda796ad455a 100644
--- a/pkgs/applications/editors/tecoc/default.nix
+++ b/pkgs/applications/editors/tecoc/default.nix
@@ -1,80 +1,12 @@
-{ stdenv
+{ callPackage
 , lib
 , fetchFromGitHub
-, ncurses
 , unstableGitUpdater
 }:
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "tecoc";
-  version = "unstable-2023-04-21";
-
-  src = fetchFromGitHub {
-    owner = "blakemcbride";
-    repo = "TECOC";
-    rev = "021d1d15242b9d6c84d70c9ffcf1871793898f0a";
-    hash = "sha256-VGIO+uiAZkdzLYmJztmnKTS4HDIVow4AimaneHj7E1M=";
-  };
-
-  buildInputs = [ ncurses ];
-
-  makefile = if stdenv.hostPlatform.isDarwin
-             then "makefile.osx"
-             else if stdenv.hostPlatform.isFreeBSD
-             then "makefile.bsd"
-             else if stdenv.hostPlatform.isOpenBSD
-             then "makefile.bsd"
-             else if stdenv.hostPlatform.isWindows
-             then "makefile.win"
-             else "makefile.linux"; # I think Linux is a safe default...
-
-  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" "-C src/" ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -d $out/bin $out/share/doc/tecoc $out/lib/teco/macros
-    install -m755 src/tecoc $out/bin
-    install -m644 src/aaout.txt doc/* $out/share/doc/tecoc
-    install -m644 lib/* lib2/* $out/lib/teco/macros
-
-    runHook postInstall
-  '';
-
-  postFixup = ''
-    pushd $out/bin
-    ln -s tecoc Make
-    ln -s tecoc mung
-    ln -s tecoc teco
-    ln -s tecoc Inspect
-    popd
-  '';
-
-  passthru.updateScript = unstableGitUpdater {
-    url = finalAttrs.meta.homepage;
-  };
-
-  meta = {
-    homepage = "https://github.com/blakemcbride/TECOC";
-    description = "A clone of the good old TECO editor";
-    longDescription = ''
-      For those who don't know: TECO is the acronym of Tape Editor and COrrector
-      (because it was a paper tape edition tool in its debut days). Now the
-      acronym follows after Text Editor and Corrector, or Text Editor
-      Character-Oriented.
-
-      TECO is a character-oriented text editor, originally developed by Dan
-      Murphy at MIT circa 1962. It is also a Turing-complete imperative
-      interpreted programming language for text manipulation, done via
-      user-loaded sets of macros. In fact, the venerable Emacs was born as a set
-      of Editor MACroS for TECO.
-
-      TECOC is a portable C implementation of TECO-11.
-    '';
-    license = {
-      url = "https://github.com/blakemcbride/TECOC/tree/master/doc/readme-1st.txt";
-    };
-    maintainers = [ lib.maintainers.AndersonTorres ];
-    platforms = lib.platforms.unix;
-  };
-})
+let
+  inherit (import ./sources.nix {
+    inherit lib fetchFromGitHub unstableGitUpdater;
+  }) tecoc-unstable;
+in
+callPackage (tecoc-unstable) {}
diff --git a/pkgs/applications/editors/tecoc/generic.nix b/pkgs/applications/editors/tecoc/generic.nix
new file mode 100644
index 000000000000..0f84355021d6
--- /dev/null
+++ b/pkgs/applications/editors/tecoc/generic.nix
@@ -0,0 +1,49 @@
+{ pname
+, version
+, src
+, passthru
+, meta
+}:
+
+{ lib
+, stdenv
+, ncurses
+}:
+
+stdenv.mkDerivation {
+  inherit pname version src passthru meta;
+
+  buildInputs = [ ncurses ];
+
+  makefile = if stdenv.hostPlatform.isDarwin
+             then "makefile.osx"
+             else if stdenv.hostPlatform.isFreeBSD
+             then "makefile.bsd"
+             else if stdenv.hostPlatform.isOpenBSD
+             then "makefile.bsd"
+             else if stdenv.hostPlatform.isWindows
+             then "makefile.win"
+             else "makefile.linux"; # I think Linux is a safe default...
+
+  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" "-C src/" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -d $out/bin $out/share/doc/tecoc $out/lib/teco/macros
+    install -m755 src/tecoc $out/bin
+    install -m644 src/aaout.txt doc/* $out/share/doc/tecoc
+    install -m644 lib/* lib2/* $out/lib/teco/macros
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    pushd $out/bin
+    ln -s tecoc Make
+    ln -s tecoc mung
+    ln -s tecoc teco
+    ln -s tecoc Inspect
+    popd
+  '';
+}
diff --git a/pkgs/applications/editors/tecoc/sources.nix b/pkgs/applications/editors/tecoc/sources.nix
new file mode 100644
index 000000000000..656cd3a50faa
--- /dev/null
+++ b/pkgs/applications/editors/tecoc/sources.nix
@@ -0,0 +1,46 @@
+{ lib
+, fetchFromGitHub
+, unstableGitUpdater
+}:
+
+{
+  tecoc-unstable = import ./generic.nix {
+    pname = "tecoc";
+    version = "unstable-2023-04-21";
+
+    src = fetchFromGitHub {
+      owner = "blakemcbride";
+      repo = "TECOC";
+      rev = "021d1d15242b9d6c84d70c9ffcf1871793898f0a";
+      hash = "sha256-VGIO+uiAZkdzLYmJztmnKTS4HDIVow4AimaneHj7E1M=";
+    };
+
+    passthru.updateScript = unstableGitUpdater {
+      url = "https://github.com/blakemcbride/TECOC";
+    };
+
+    meta = {
+      homepage = "https://github.com/blakemcbride/TECOC";
+      description = "A clone of the good old TECO editor";
+      longDescription = ''
+        For those who don't know: TECO is the acronym of Tape Editor and COrrector
+        (because it was a paper tape edition tool in its debut days). Now the
+        acronym follows after Text Editor and Corrector, or Text Editor
+        Character-Oriented.
+
+        TECO is a character-oriented text editor, originally developed by Dan
+        Murphy at MIT circa 1962. It is also a Turing-complete imperative
+        interpreted programming language for text manipulation, done via
+        user-loaded sets of macros. In fact, the venerable Emacs was born as a set
+        of Editor MACroS for TECO.
+
+        TECOC is a portable C implementation of TECO-11.
+      '';
+      license = {
+        url = "https://github.com/blakemcbride/TECOC/tree/master/doc/readme-1st.txt";
+      };
+      maintainers = [ lib.maintainers.AndersonTorres ];
+      platforms = lib.platforms.unix;
+    };
+  };
+}
