From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: Fix systemd-{cryptenroll,cryptsetup} TPM2 and FIDO2 support (attempt #3)
Date: Wed, 09 Nov 2022 22:37:49 +0000
Message-ID: <189676.rc1018479941@nixpkgs.nixlore.dev>
In-Reply-To: <189676.rc1018250678@nixpkgs.nixlore.dev>
References: <189676@nixpkgs.nixlore.dev> <189676.rc1018250678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189676#discussion_r1018479941
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -332,7 +332,10 @@ in {
>    config = mkIf (config.boot.initrd.enable && cfg.enable) {
>      system.build = { inherit initialRamdisk; };
>  
> -    boot.initrd.availableKernelModules = [ "autofs4" ]; # systemd needs this for some features
> +    boot.initrd.availableKernelModules = [
> +      "autofs4"           # systemd needs this for some features
> +      "tpm-tis" "tpm-crb" # systemd-cryptenroll

fair enough. iirc we _can_ determine at eval time if the kernel even has these modules enabled. maybe using `system.requiredKernelConfig`?
