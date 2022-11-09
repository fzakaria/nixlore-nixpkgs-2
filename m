From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: Fix systemd-{cryptenroll,cryptsetup} TPM2 and FIDO2 support (attempt #3)
Date: Wed, 09 Nov 2022 21:03:26 +0000
Message-ID: <189676.rc1018411918@nixpkgs.nixlore.dev>
In-Reply-To: <189676.rc1018250678@nixpkgs.nixlore.dev>
References: <189676@nixpkgs.nixlore.dev> <189676.rc1018250678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189676#discussion_r1018411918
X-GitHub-Login: zhaofengli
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

I guess we can have a new option under `boot.initrd.luks.devices.<name>` that indicates whether a LUKS makes use of cryptenroll-based TPM2/FIDO2 unlocking, and only insert the modules and extra files when a volume with those options enabled exists. However, this can be confusing for non-systemd-stage1 users, especially when `boot.initrd.luks.devices.<name>.fido2` already exists.
