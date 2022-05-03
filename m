From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsWrapper: Put autoloads behind optional flag
Date: Tue, 03 May 2022 12:22:43 +0000
Message-ID: <171393.patch.c9a4439a993d@nixpkgs.nixlore.dev>
In-Reply-To: <171393@nixpkgs.nixlore.dev>
References: <171393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171393/commits/c9a4439a993dd98c1f4ab54d2d05ae88e6f2a282
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This puts the recently introduced autoloads for emacs behind an optional
flag, which is off by default.

See https://github.com/NixOS/nixpkgs/pull/168954 for more information.
---
 pkgs/applications/editors/emacs/generic.nix |  3 ++-
 pkgs/build-support/emacs/wrapper.nix        | 15 ++++++++++-----
 2 files changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
index b1c8a8d6cc9b..9cc95fa449ec 100644
--- a/pkgs/applications/editors/emacs/generic.nix
+++ b/pkgs/applications/editors/emacs/generic.nix
@@ -38,6 +38,7 @@
   else if withMotif then "motif"
   else if withAthena then "athena"
   else "lucid")
+, withAutoloads ? false
 }:
 
 assert (libXft != null) -> libpng != null;      # probably a bug
@@ -215,7 +216,7 @@ let emacs = stdenv.mkDerivation (lib.optionalAttrs nativeComp {
   ];
 
   passthru = {
-    inherit nativeComp;
+    inherit nativeComp withAutoloads;
     pkgs = dontRecurseIntoAttrs (emacsPackagesFor emacs);
     tests = { inherit (nixosTests) emacs-daemon; };
   };
diff --git a/pkgs/build-support/emacs/wrapper.nix b/pkgs/build-support/emacs/wrapper.nix
index d61f6967c4b8..ced246d3c0ee 100644
--- a/pkgs/build-support/emacs/wrapper.nix
+++ b/pkgs/build-support/emacs/wrapper.nix
@@ -42,6 +42,8 @@ let
 
   nativeComp = emacs.nativeComp or false;
 
+  withAutoloads = emacs.withAutoloads or false;
+
 in
 
 packagesFun: # packages explicitly requested by the user
@@ -199,10 +201,12 @@ runCommand
       local progname=$(basename "$prog")
       local autoloadExpression=""
       rm -f "$out/bin/$progname"
-      if [[ $progname == emacs ]]; then
-        # progs other than "emacs" do not understand the `-l` switches
-        autoloadExpression="-l cl-loaddefs -l nix-generated-autoload"
-      fi
+      ${optionalString withAutoloads ''
+        if [[ $progname == emacs ]]; then
+          # progs other than "emacs" do not understand the `-l` switches
+          autoloadExpression="-l cl-loaddefs -l nix-generated-autoload"
+        fi
+      ''}
 
       substitute ${./wrapper.sh} $out/bin/$progname \
         --subst-var-by bash ${emacs.stdenv.shell} \
@@ -228,7 +232,8 @@ runCommand
         --subst-var-by bash ${emacs.stdenv.shell} \
         --subst-var-by wrapperSiteLisp "$deps/share/emacs/site-lisp" \
         --subst-var-by wrapperSiteLispNative "$deps/share/emacs/native-lisp:" \
-        --subst-var-by autoloadExpression "-l cl-loaddefs -l nix-generated-autoload" \
+        --subst-var-by autoloadExpression \
+          '"${optionalString withAutoloads "-l cl-loaddefs -l nix-generated-autoload"}"' \
         --subst-var-by prog "$emacs/Applications/Emacs.app/Contents/MacOS/Emacs"
       chmod +x $out/Applications/Emacs.app/Contents/MacOS/Emacs
     fi
