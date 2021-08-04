From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termius: switch to a snap source
Date: Wed, 04 Aug 2021 14:55:44 +0000
Message-ID: <132557.rc682696093@nixpkgs.nixlore.dev>
In-Reply-To: <132557.patch.5ff54697d04c@nixpkgs.nixlore.dev>
References: <132557@nixpkgs.nixlore.dev> <132557.patch.5ff54697d04c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132557#discussion_r682696093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/termius/default.nix b/pkgs/applications/networking/termius/default.nix
> @@ -36,30 +38,41 @@ stdenv.mkDerivation rec {
> [...]
>  
>    buildInputs = atomEnv.packages;
>  
> -  unpackPhase = "dpkg-deb -x $src .";
> +  unpackPhase = ''
> +      runHook preUnpack
> +      unsquashfs "$src"
> +      runHook postUnpack

```suggestion
    runHook preUnpack
    unsquashfs "$src"
    runHook postUnpack
```
