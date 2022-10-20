From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Thu, 20 Oct 2022 16:33:14 +0000
Message-ID: <155851.c1285846188@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1285846188
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try like this

```patch
--- a/default.nix
+++ b/default.nix
@@ -13,9 +13,4 @@ let
     lisp = "${pkgs.sbcl}/bin/sbcl --script";
     dontStrip = true;
   };
-in
-asdf-only.overrideAttrs (final: prev: {
-  buildPhase = prev.buildPhase + ''
-    ${prev.lisp} build.lisp
-  '';
-})
+in asdf-only

```
