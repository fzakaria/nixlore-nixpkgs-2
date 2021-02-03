From: "duairc" <duairc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: goimapnotify: sh not found in $PATH when retrieving password
Date: Wed, 03 Feb 2021 02:25:55 +0000
Message-ID: <111688.c772163595@nixpkgs.nixlore.dev>
In-Reply-To: <111688@nixpkgs.nixlore.dev>
References: <111688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111688#issuecomment-772163595
X-GitHub-Login: duairc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not an expert either, but I think something like this would work:

```diff
diff --git a/pkgs/tools/networking/goimapnotify/default.nix b/pkgs/tools/networking/goimapnotify/default.nix
index 4232a5a4fed..6ee95f2df99 100644
--- a/pkgs/tools/networking/goimapnotify/default.nix
+++ b/pkgs/tools/networking/goimapnotify/default.nix
@@ -13,6 +13,10 @@ buildGoPackage rec {
     sha256 = "1d42gd3m2rkvy985d181dbcm5i3f7xsg2z8z6s4bpvw24pfnzs42";
   };
 
+  postPatch = ''
+    substituteInPlace command.go --replace '"sh"' '"/bin/sh"'
+  '';
+
   goDeps = ./deps.nix;
 
   meta = with lib; {
```
