From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make QMK actually work as per the official documentation
Date: Sun, 15 Aug 2021 18:22:36 +0000
Message-ID: <130847.rc689125605@nixpkgs.nixlore.dev>
In-Reply-To: <130847.patch.b32f827d2437@nixpkgs.nixlore.dev>
References: <130847@nixpkgs.nixlore.dev> <130847.patch.b32f827d2437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130847#discussion_r689125605
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qmk/default.nix b/pkgs/tools/misc/qmk/default.nix
> @@ -27,13 +39,23 @@ buildPythonApplication rec {
> [...]
>      milc
>      pygments
> +    pyrsistent
>      pyusb
> +  ] ++ [ # Binaries need to be in the path so this is in propagatedBuildInputs
> +    avrdude
> +    dfu-programmer
> +    dfu-util

```suggestion
    dfu-util
    teensy-loader-cli
```
Please also add `teensy-loader-cli`, so that Teensy boards can be flashed (the tool is tiny and does not have any dependencies except libusb, which is already in the dependency tree).
