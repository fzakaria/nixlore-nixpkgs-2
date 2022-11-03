From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: 31.0.3p1 -> 33.0.3
Date: Thu, 03 Nov 2022 16:08:04 +0000
Message-ID: <196144.rc1013114149@nixpkgs.nixlore.dev>
In-Reply-To: <196144.rc1003646721@nixpkgs.nixlore.dev>
References: <196144@nixpkgs.nixlore.dev> <196144.rc1003646721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196144#discussion_r1013114149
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

I'm kind of more confused now because I see you are right about the fakeSha256 and fakeHash-values but:

If I use fakeSha256 in android-tools e.g. my error-message using `nix-shell -p android-tools` looks like:
```
error: hash mismatch in fixed-output derivation '/nix/store/dpb2xsnr0ya8qym3rxf6z5n2fykcygzl-android-tools-33.0.3.tar.xz.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-jOF02reB1d69Ke0PllciMfd3vuGbjvPBZ+M9PqdnC8U=
```

So that's why I came up using this value/format. To mix it up like using sha256 = lib.fakeHash sound really wrong and I could see a benefits for newer users to technically disallowing it.
