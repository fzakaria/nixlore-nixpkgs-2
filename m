From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] git: don't build GUI programs without guiSupport
Date: Mon, 07 Dec 2026 09:01:52 +0000
Message-ID: <598661.patch.cd53854f52d5@nixpkgs.nixlore.dev>
In-Reply-To: <598661@nixpkgs.nixlore.dev>
References: <598661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598661/commits/cd53854f52d5235f929e11762959750316618011
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `guiSupport` hasn't been set to `true` as part of the inputs for the
git package (by default, this is only true for gitFull), we shouldn't
attempt to build gitk or git-gui.  To achieve that, use the documented
upstream build flag of `NO_TCLTK`, rather than building the executables
then deleting them in the postInstall phase.

This is also necessary to be able to build git without gettext as an
input: git-gui will look for gettext as part of its build regardless of
the value of `NO_GETTEXT`.  If it can't find it, it'll fall back to a
tclsh script, but if `guiSupport` is false, `tcl` won't be in the build
environment either.  That causes the git-gui build -- and therefore the
overall build -- to fail.
---
 pkgs/by-name/gi/git/package.nix | 29 ++++++++++-------------------
 1 file changed, 10 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index 81c273c86107..e36483c517ca 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -256,6 +256,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ (if stdenv.hostPlatform.isDarwin then [ "NO_APPLE_COMMON_CRYPTO=1" ] else [ "sysconfdir=/etc" ])
   ++ lib.optional (!withGettext) "NO_GETTEXT=YesPlease"
+  ++ lib.optional (!guiSupport) "NO_TCLTK=YesPlease"
   ++ lib.optional withpcre2 "USE_LIBPCRE2=1"
   # git-gui refuses to start with the version of tk distributed with
   # macOS Catalina. We can prevent git from building the .app bundle
@@ -447,25 +448,15 @@ stdenv.mkDerivation (finalAttrs: {
     make "''${flagsArray[@]}" install install-html \
       -C Documentation
   ''
-
-  + (
-    if guiSupport then
-      ''
-        # Wrap Tcl/Tk programs
-        for prog in bin/gitk libexec/git-core/{git-gui,git-citool,git-gui--askpass}; do
-          sed -i -e "s|exec 'wish'|exec '${tk}/bin/wish'|g" \
-                 -e "s|exec wish|exec '${tk}/bin/wish'|g" \
-                 "$out/$prog"
-        done
-        ln -s $out/share/git/contrib/completion/git-completion.bash $out/share/bash-completion/completions/gitk
-      ''
-    else
-      ''
-        for prog in bin/gitk libexec/git-core/git-gui; do
-          rm "$out/$prog"
-        done
-      ''
-  )
+  + lib.optionalString guiSupport ''
+    # Wrap Tcl/Tk programs
+    for prog in bin/gitk libexec/git-core/{git-gui,git-citool,git-gui--askpass}; do
+      sed -i -e "s|exec 'wish'|exec '${tk}/bin/wish'|g" \
+             -e "s|exec wish|exec '${tk}/bin/wish'|g" \
+             "$out/$prog"
+    done
+    ln -s $out/share/git/contrib/completion/git-completion.bash $out/share/bash-completion/completions/gitk
+  ''
   + lib.optionalString osxkeychainSupport ''
     # enable git-credential-osxkeychain on darwin if desired (default)
     mkdir -p $out/etc
