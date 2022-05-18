From: =?utf-8?q?Ellis_Keny=C5=91?= <ellis@coreblue.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsWrapper: don't apply hardcoded substitution
Date: Wed, 18 May 2022 07:09:18 +0000
Message-ID: <173468.patch.418cd58cda19@nixpkgs.nixlore.dev>
In-Reply-To: <173468@nixpkgs.nixlore.dev>
References: <173468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173468/commits/418cd58cda19d54bd107200b63cac2ac6c1eccec
X-GitHub-Login: elken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently breaks cask which is trying to interpret the flags as its own
arguments.
---
 pkgs/build-support/emacs/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/emacs/wrapper.nix b/pkgs/build-support/emacs/wrapper.nix
index d61f6967c4b8..1ee9b8b9f535 100644
--- a/pkgs/build-support/emacs/wrapper.nix
+++ b/pkgs/build-support/emacs/wrapper.nix
@@ -228,7 +228,7 @@ runCommand
         --subst-var-by bash ${emacs.stdenv.shell} \
         --subst-var-by wrapperSiteLisp "$deps/share/emacs/site-lisp" \
         --subst-var-by wrapperSiteLispNative "$deps/share/emacs/native-lisp:" \
-        --subst-var-by autoloadExpression "-l cl-loaddefs -l nix-generated-autoload" \
+        --subst-var-by autoloadExpression \
         --subst-var-by prog "$emacs/Applications/Emacs.app/Contents/MacOS/Emacs"
       chmod +x $out/Applications/Emacs.app/Contents/MacOS/Emacs
     fi
