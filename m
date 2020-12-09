From: "archseer" <archseer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kernel: Switch to ZSTD compression & manual-config.nix improvements
Date: Wed, 09 Dec 2020 08:14:02 +0000
Message-ID: <105777.rc539094537@nixpkgs.nixlore.dev>
In-Reply-To: <105777.rc539088353@nixpkgs.nixlore.dev>
References: <105777@nixpkgs.nixlore.dev> <105777.rc539088353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105777#discussion_r539094537
X-GitHub-Login: archseer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -299,13 +299,15 @@ stdenv.mkDerivation ((drvAttrs config stdenv.hostPlatform.platform kernelPatches
> [...]
>        ++ optional  (stdenv.hostPlatform.platform.kernelTarget == "uImage") buildPackages.ubootTools
>        ++ optional  (stdenv.lib.versionAtLeast version "4.14" && stdenv.lib.versionOlder version "5.8") libelf
>        # Removed util-linuxMinimal since it should not be a dependency.
>        ++ optionals (stdenv.lib.versionAtLeast version "4.16") [ bison flex ]
>        ++ optional  (stdenv.lib.versionAtLeast version "5.2")  cpio
>        ++ optional  (stdenv.lib.versionAtLeast version "5.8")  elfutils
> +      # zstd is not available in stdenv
> +      ++ optional  (config.isEnabled "KERNEL_ZSTD")  zstd

Ah okay, `isEnabled` is available only within drvAttrs...

https://github.com/NixOS/nixpkgs/blob/43d8486456d558fdbba77896d301541506d2c685/pkgs/os-specific/linux/kernel/manual-config.nix#L82 

Not sure what the cleanest solution is, moving this one level up? It redefines `config` though so it might break something else.
