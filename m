From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracker: add darwin support
Date: Tue, 02 Aug 2022 13:50:24 +0000
Message-ID: <184293.rc935622090@nixpkgs.nixlore.dev>
In-Reply-To: <184293.patch.00f3d67bff6d@nixpkgs.nixlore.dev>
References: <184293@nixpkgs.nixlore.dev> <184293.patch.00f3d67bff6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184293#discussion_r935622090
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tracker/default.nix b/pkgs/development/libraries/tracker/default.nix
> @@ -103,7 +106,7 @@ stdenv.mkDerivation rec {
>      # though, so we need to replace the absolute path with a local one during build.
>      # We are using a symlink that will be overridden during installation.
>      mkdir -p $out/lib
> -    ln -s $PWD/src/libtracker-sparql/libtracker-sparql-3.0.so $out/lib/libtracker-sparql-3.0.so.0
> +    ln -s $PWD/src/libtracker-sparql/libtracker-sparql-3.0${if stdenv.isDarwin then ".0.dylib" else ".so"} $out/lib/libtracker-sparql-3.0${if stdenv.isDarwin then ".0.dylib" else ".so.0"}

```suggestion
    ln -s src/libtracker-sparql/libtracker-sparql-3.0${lib.optionalString stdenv.isDarwin ".0"}${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/libtracker-sparql-3.0${if stdenv.isDarwin then ".0${stdenv.hostPlatform.extensions.sharedLibrary}" else "${stdenv.hostPlatform.extensions.sharedLibrary}.0"}
```
This can probably shortened a bit but I hope my idea gets transported
