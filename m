From: "dark-ether" <dark-ether@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc94.gi-gtk: unbreak dependencies and package
Date: Sat, 25 Feb 2023 18:08:26 +0000
Message-ID: <205814.rc1117957407@nixpkgs.nixlore.dev>
In-Reply-To: <205814.rc1111228657@nixpkgs.nixlore.dev>
References: <205814@nixpkgs.nixlore.dev> <205814.rc1111228657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205814#discussion_r1117957407
X-GitHub-Login: dark-ether
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
> @@ -214,4 +214,20 @@ in {
> [...]
> +  gi-atk = __CabalEagerPkgConfigWorkaround super.gi-atk;
> +  gi-cairo = __CabalEagerPkgConfigWorkaround super.gi-cairo;
> +  gi-gdk = __CabalEagerPkgConfigWorkaround super.gi-gdk;
> +  gi-gdkpixbuf = __CabalEagerPkgConfigWorkaround super.gi-gdkpixbuf;
> +  gi-gdk_4_0_5 = __CabalEagerPkgConfigWorkaround super.gi-gdk_4_0_5;
> +  gi-gio = __CabalEagerPkgConfigWorkaround super.gi-gio;
> +  gi-glib = __CabalEagerPkgConfigWorkaround super.gi-glib;
> +  gi-gmodule = __CabalEagerPkgConfigWorkaround (overrideCabal (drv: {libraryPkgconfigDepends = [pkgs.glib];}) super.gi-gmodule);

gi-gmodule has the following code 
```nix
"gi-gmodule" = callPackage
    ({ mkDerivation, base, bytestring, Cabal, containers, gi-glib
     , gmodule, haskell-gi, haskell-gi-base, haskell-gi-overloading
     , text, transformers
     }:
     mkDerivation {
       pname = "gi-gmodule";
       version = "2.0.3";
       sha256 = "043n3nyxy29chzc7xzhinp40yxazlikqcjdbm3pvh344jv7m5xjx";
       setupHaskellDepends = [ base Cabal gi-glib haskell-gi ];
       libraryHaskellDepends = [
         base bytestring containers gi-glib haskell-gi haskell-gi-base
         haskell-gi-overloading text transformers
       ];
       libraryPkgconfigDepends = [ gmodule ];
       description = "GModule bindings";
       license = lib.licenses.lgpl21Only;
     }) {gmodule = null;};
``` 
because gmodule is null it doesn't find its dependency glib which is necessary for compiling. on second thought it should probably be commented
