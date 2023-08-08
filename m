From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: disable KUnit
Date: Tue, 08 Aug 2023 09:52:16 +0000
Message-ID: <247826.rc1286886498@nixpkgs.nixlore.dev>
In-Reply-To: <247826@nixpkgs.nixlore.dev>
References: <247826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247826#discussion_r1286886498
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-rpi.nix b/pkgs/os-specific/linux/kernel/linux-rpi.nix
> @@ -39,6 +39,9 @@ lib.overrideDerivation (buildLinux (args // {
>      # The v7 defconfig has this set to '-v7' which screws up our modDirVersion.
>      sed -i $buildRoot/.config -e 's/^CONFIG_LOCALVERSION=.*/CONFIG_LOCALVERSION=""/'
>      sed -i $buildRoot/include/config/auto.conf -e 's/^CONFIG_LOCALVERSION=.*/CONFIG_LOCALVERSION=""/'
> +    # vc4 crashes on load with CONFIG_KUNIT=m
> +    # https://github.com/NixOS/nixos-hardware/issues/631#issuecomment-1585757552

```suggestion
    # https://github.com/raspberrypi/linux/issues/5568
```
IMO it's better to link to the upstream bug report, so that it's easy to check when this modification can be dropped later. Or both, perhaps.
