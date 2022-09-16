From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] allow fetchpatch everywhere, without restrictions
Date: Fri, 16 Sep 2022 09:11:57 +0000
Message-ID: <188587.rc972815067@nixpkgs.nixlore.dev>
In-Reply-To: <188587.patch.34f871a527b6@nixpkgs.nixlore.dev>
References: <188587@nixpkgs.nixlore.dev> <188587.patch.34f871a527b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188587#discussion_r972815067
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/boot.nix b/pkgs/build-support/fetchurl/boot.nix
> @@ -23,3 +28,21 @@ import <nix/fetchurl.nix> {
> [...]
>      else builtins.head (mirrors.${builtins.elemAt m 0}) + (builtins.elemAt m 1);
>  }
> +else stdenv.mkDerivation {
> +  inherit name;
> +  srcs = [ ];
> +  unpackPhase = ''
> +    runHook preUnpack
> +    cp '${fetchurl (args // { postFetch=null; hash=""; sha256=""; __impure=true; })}' $out

```suggestion
    cp '${fetchurl (args // { postFetch = null; hash = ""; sha256 = ""; __impure=true; })}' $out
```
