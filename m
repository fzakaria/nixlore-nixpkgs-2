From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: 31.0.3p1 -> 33.0.3
Date: Thu, 03 Nov 2022 16:10:58 +0000
Message-ID: <196144.rc1013117553@nixpkgs.nixlore.dev>
In-Reply-To: <196144.rc1003646721@nixpkgs.nixlore.dev>
References: <196144@nixpkgs.nixlore.dev> <196144.rc1003646721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196144#discussion_r1013117553
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/android-tools/default.nix b/pkgs/tools/misc/android-tools/default.nix
> @@ -9,11 +9,11 @@ in
> [...]
>    pname = "android-tools";
> -  version = "31.0.3p1";
> +  version = "33.0.3";
>  
>    src = fetchurl {
>      url = "https://github.com/nmeum/android-tools/releases/download/${version}/android-tools-${version}.tar.xz";
> -    sha256 = "1f2svy381r798hjinrc2xiwz13gkkqxfill343zvv8jqkn8rzxhf";
> +    sha256 = "sha256-jOF02reB1d69Ke0PllciMfd3vuGbjvPBZ+M9PqdnC8U=";

Okay formats in error-message are the same using colmena as I originally thought (before realizing that I mostly use nix-shell to only evaluate this package and test the results after) it could be relevant.

```
[ERROR]   stderr) error: hash mismatch in fixed-output derivation '/nix/store/dpb2xsnr0ya8qym3rxf6z5n2fykcygzl-android-tools-33.0.3.tar.xz.drv':
[ERROR]   stderr)          specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
[ERROR]   stderr)             got:    sha256-jOF02reB1d69Ke0PllciMfd3vuGbjvPBZ+M9PqdnC8U=
```

Okay, and I guess it's that simple: there is no other notice of the used algorithm that's why this format was chosen in error-messages regarding the option/value used.
