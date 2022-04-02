From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-1: move lvm2 setup to lvm module
Date: Sat, 02 Apr 2022 23:21:30 +0000
Message-ID: <157044.rc841130159@nixpkgs.nixlore.dev>
In-Reply-To: <157044.patch.daa87a4c2a4a@nixpkgs.nixlore.dev>
References: <157044@nixpkgs.nixlore.dev> <157044.patch.daa87a4c2a4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157044#discussion_r841130159
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/lvm.nix b/nixos/modules/tasks/lvm.nix
> @@ -24,6 +24,19 @@ in {
>      ({
>        # minimal configuration file to make lvmconfig/lvm2-activation-generator happy
>        environment.etc."lvm/lvm.conf".text = "config {}";
> +      boot.initrd.extraUtilsCommands = ''
> +        # Copy dmsetup and lvm.
> +        copy_bin_and_libs ${getBin pkgs.lvm2}/bin/dmsetup
> +        copy_bin_and_libs ${getBin pkgs.lvm2}/bin/lvm
> +        # Test lvm programs

This could be moved to `boot.initrd.extraUtilsCommandsTest`
