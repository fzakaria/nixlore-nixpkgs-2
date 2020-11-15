From: "Matt Jones" <matt-biz@mhjones.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emacs: Link native-lisp directory into Mac app
Date: Sun, 15 Nov 2020 20:35:06 +0000
Message-ID: <103933.patch.ab220e7f4e71@nixpkgs.nixlore.dev>
In-Reply-To: <103933@nixpkgs.nixlore.dev>
References: <103933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103933/commits/ab220e7f4e71b8b0b66c3642ab89a15900f67c72
X-GitHub-Login: nuance
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the symlink, the application can't be launched.

Fixes <https://github.com/nix-community/emacs-overlay/issues/71>
---
 pkgs/applications/editors/emacs/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
index f2904f3e012b..b396e2279a63 100644
--- a/pkgs/applications/editors/emacs/generic.nix
+++ b/pkgs/applications/editors/emacs/generic.nix
@@ -151,6 +151,8 @@ in stdenv.mkDerivation {
   '' + lib.optionalString withNS ''
     mkdir -p $out/Applications
     mv nextstep/Emacs.app $out/Applications
+  '' + lib.optionalString (nativeComp && withNS) ''
+    ln -snf $out/lib/emacs/28.0.50/native-lisp $out/Applications/Emacs.app/Contents/native-lisp
   '';
 
   postFixup = lib.concatStringsSep "\n" [
