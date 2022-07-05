From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Compressed firmware
Date: Tue, 05 Jul 2022 17:40:16 +0000
Message-ID: <172820.rc914041880@nixpkgs.nixlore.dev>
In-Reply-To: <172820.rc903764308@nixpkgs.nixlore.dev>
References: <172820@nixpkgs.nixlore.dev> <172820.rc903764308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172820#discussion_r914041880
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -171,6 +171,11 @@ let
>        mv etc/udev/hwdb.bin $out
>      '';
>  
> +  compressFirmware = if config.boot.kernelPackages.kernelAtLeast "5.3" then

> It probably would been better to check the actual kernel options

It requires an IFD (import from derivation) as the configuration is *built* using a Nix build. This in turn causes other issues.

AFAIK there is no good solution to this problem, short of reworking how the kernel is built to force inclusion of the whole config in the Nixpkgs repo, rather than only the desired config options.
