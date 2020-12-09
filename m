From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kernel: Switch to ZSTD compression & manual-config.nix improvements
Date: Wed, 09 Dec 2020 10:41:47 +0000
Message-ID: <105777.rc539197493@nixpkgs.nixlore.dev>
In-Reply-To: <105777.rc539088353@nixpkgs.nixlore.dev>
References: <105777@nixpkgs.nixlore.dev> <105777.rc539088353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105777#discussion_r539197493
X-GitHub-Login: Mic92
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

Yeah. Let's just added to `nativeBuildInputs` unconditionally. The expression is already quite complex.
