From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Wed, 06 Jan 2021 19:15:59 +0000
Message-ID: <92708.rc552912864@nixpkgs.nixlore.dev>
In-Reply-To: <92708.patch.be94ded77feb@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev> <92708.patch.be94ded77feb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#discussion_r552912864
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freeimage/default.nix b/pkgs/development/libraries/freeimage/default.nix
> @@ -1,48 +1,38 @@
> [...]
>    postBuild = lib.optionalString (!stdenv.isDarwin) ''
>      make -f Makefile.fip
>    '';
>  
>    preInstall = ''
>      mkdir -p $out/include $out/lib
> +    export INCDIR=$out/include
> +    export INSTALLDIR=$out/lib

```nix
INCDIR = "${placeholder "out"}/include";
INSTALLDIR = "${placeholder "out"}/lib";

preInstall = ''
  mkdir -p $INCDIR $INSTALLDIR
'';
```
