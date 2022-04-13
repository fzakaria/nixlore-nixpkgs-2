From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1-systemd: Add LVM2 support (+ test)
Date: Wed, 13 Apr 2022 22:09:34 +0000
Message-ID: <168302.rc849936991@nixpkgs.nixlore.dev>
In-Reply-To: <168302.rc849859434@nixpkgs.nixlore.dev>
References: <168302@nixpkgs.nixlore.dev> <168302.rc849859434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168302#discussion_r849936991
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/lvm.nix b/nixos/modules/tasks/lvm.nix
> @@ -47,13 +57,15 @@ in {
> [...]
> +        extraUtilsCommands = mkIf (!config.boot.initrd.systemd.enable) ''
>            for BIN in ${pkgs.thin-provisioning-tools}/bin/*; do
>              copy_bin_and_libs $BIN
>            done
>          '';
>  
> -        extraUtilsCommandsTest = ''
> +        extraUtilsCommandsTest = mkIf (!config.boot.initrd.systemd.enable) ''

Good idea!
