From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Compressed firmware
Date: Tue, 05 Jul 2022 18:00:55 +0000
Message-ID: <172820.rc914057650@nixpkgs.nixlore.dev>
In-Reply-To: <172820.rc903764308@nixpkgs.nixlore.dev>
References: <172820@nixpkgs.nixlore.dev> <172820.rc903764308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172820#discussion_r914057650
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -171,6 +171,11 @@ let
>        mv etc/udev/hwdb.bin $out
>      '';
>  
> +  compressFirmware = if config.boot.kernelPackages.kernelAtLeast "5.3" then

> It requires an IFD (import from derivation) as the configuration is _built_ using a Nix build. This in turn causes other issues.

Yes and no. That's sort of already how all of this works, right now. We _have_ `system.requiredKernelConfig`.
`manual-config.nix` kernel already has a `allowImportFromDerivation` parameter (which defaults to false).

IMHO our kernel config and build system, which features [amazing code like this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/generate-config.pl#L122-L126), is in need of an overhaul.
