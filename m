From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make QMK actually work as per the official documentation
Date: Sun, 15 Aug 2021 18:13:48 +0000
Message-ID: <130847.rc689124611@nixpkgs.nixlore.dev>
In-Reply-To: <130847.patch.b32f827d2437@nixpkgs.nixlore.dev>
References: <130847@nixpkgs.nixlore.dev> <130847.patch.b32f827d2437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130847#discussion_r689124611
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qmk/default.nix b/pkgs/tools/misc/qmk/default.nix
> @@ -27,13 +39,23 @@ buildPythonApplication rec {
> [...]
> +    pyrsistent
>      pyusb
> +  ] ++ [ # Binaries need to be in the path so this is in propagatedBuildInputs
> +    avrdude
> +    dfu-programmer
> +    dfu-util
> +    gcc-arm-embedded
> +    pkgsCross.avr.buildPackages.binutils

```suggestion
    pkgsCross.avr.buildPackages.binutils
    pkgsCross.avr.buildPackages.binutils.bintools
```
See my comment: https://github.com/NixOS/nixpkgs/pull/130847#issuecomment-899090604 — AVR firmwares don't compile without this.
