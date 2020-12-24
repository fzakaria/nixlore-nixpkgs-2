From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: slash-terminate comp-eln-load-path
Date: Thu, 24 Dec 2020 23:58:38 +0000
Message-ID: <107551.patch.5385e4d27efa@nixpkgs.nixlore.dev>
In-Reply-To: <107551@nixpkgs.nixlore.dev>
References: <107551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107551/commits/5385e4d27efa20846c9c3fc66baf27a50787d1eb
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs/generic.nix | 2 +-
 pkgs/build-support/emacs/setup-hook.sh      | 2 +-
 pkgs/build-support/emacs/wrapper.nix        | 4 ++--
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
index 101dbdaa2e94..d474909f6dad 100644
--- a/pkgs/applications/editors/emacs/generic.nix
+++ b/pkgs/applications/editors/emacs/generic.nix
@@ -159,7 +159,7 @@ in stdenv.mkDerivation (lib.optionalAttrs nativeComp {
   '' + lib.optionalString nativeComp ''
     mkdir -p $out/share/emacs/native-lisp
     $out/bin/emacs --batch \
-      --eval "(add-to-list 'comp-eln-load-path \"$out/share/emacs/native-lisp\")" \
+      --eval "(add-to-list 'comp-eln-load-path \"$out/share/emacs/native-lisp/\")" \
       -f batch-native-compile $out/share/emacs/site-lisp/site-start.el
   '';
 
diff --git a/pkgs/build-support/emacs/setup-hook.sh b/pkgs/build-support/emacs/setup-hook.sh
index f6f2331b8e02..e152013f12a6 100644
--- a/pkgs/build-support/emacs/setup-hook.sh
+++ b/pkgs/build-support/emacs/setup-hook.sh
@@ -18,7 +18,7 @@ addEmacsVars () {
   addToEmacsLoadPath "$1/share/emacs/site-lisp"
 
   if [ -n "${addEmacsNativeLoadPath:-}" ]; then
-    addToEmacsNativeLoadPath "$1/share/emacs/native-lisp"
+    addToEmacsNativeLoadPath "$1/share/emacs/native-lisp/"
   fi
 
   # Add sub paths to the Emacs load path if it is a directory
diff --git a/pkgs/build-support/emacs/wrapper.nix b/pkgs/build-support/emacs/wrapper.nix
index a3136839122d..421824137fe0 100644
--- a/pkgs/build-support/emacs/wrapper.nix
+++ b/pkgs/build-support/emacs/wrapper.nix
@@ -182,7 +182,7 @@ runCommand
       substitute ${./wrapper.sh} $out/bin/$progname \
         --subst-var-by bash ${emacs.stdenv.shell} \
         --subst-var-by wrapperSiteLisp "$deps/share/emacs/site-lisp" \
-        --subst-var-by wrapperSiteLispNative "$deps/share/emacs/native-lisp:" \
+        --subst-var-by wrapperSiteLispNative "$deps/share/emacs/native-lisp/:" \
         --subst-var prog
       chmod +x $out/bin/$progname
     done
@@ -206,7 +206,7 @@ runCommand
 
       makeWrapper $emacs/Applications/Emacs.app/Contents/MacOS/Emacs $out/Applications/Emacs.app/Contents/MacOS/Emacs \
         --suffix EMACSLOADPATH ":" "$deps/share/emacs/site-lisp:" \
-        --suffix EMACSNATIVELOADPATH ":" "$deps/share/emacs/native-lisp:"
+        --suffix EMACSNATIVELOADPATH ":" "$deps/share/emacs/native-lisp/:"
     fi
 
     mkdir -p $out/share
