From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: Fix systemd-{cryptenroll,cryptsetup} TPM2 and FIDO2 support (attempt #3)
Date: Wed, 09 Nov 2022 21:57:13 +0000
Message-ID: <189676.rc1018452677@nixpkgs.nixlore.dev>
In-Reply-To: <189676.rc1018250678@nixpkgs.nixlore.dev>
References: <189676@nixpkgs.nixlore.dev> <189676.rc1018250678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189676#discussion_r1018452677
X-GitHub-Login: flokli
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

I'd prefer if disabling these kernel modules would an opt-in config option.

We can't determine at evaluation time if there's a fido luks slot configured.
