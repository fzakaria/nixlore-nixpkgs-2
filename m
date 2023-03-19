From: "Lucas Franceschino" <lucas.franceschino@inria.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/75] emacs: add missing `libXi` dependency when enabling `withXinput2`
Date: Sun, 19 Mar 2023 03:16:53 +0000
Message-ID: <221951.patch.0efb400ade2e@nixpkgs.nixlore.dev>
In-Reply-To: <221951@nixpkgs.nixlore.dev>
References: <221951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221951/commits/0efb400ade2ece459645763853f98b055a11fcf7
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without libXi, the configure flag `--with-xinput2` has no effect.

This can be verified by looking up the variable `system-configuration-features` in Emacs.
---
 pkgs/applications/editors/emacs/generic.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
index 77adcd27f500..b322e19098cc 100644
--- a/pkgs/applications/editors/emacs/generic.nix
+++ b/pkgs/applications/editors/emacs/generic.nix
@@ -32,6 +32,7 @@
 , libXaw
 , libXcursor
 , libXft
+, libXi
 , libXpm
 , libgccjit
 , libjpeg
@@ -274,6 +275,8 @@ mkDerivation (finalAttrs: {
     libpng
     librsvg
     libtiff
+  ] ++ lib.optionals withXinput2 [
+    libXi
   ] ++ lib.optionals withXwidgets [
     webkitgtk
   ] ++ lib.optionals stdenv.isDarwin [
