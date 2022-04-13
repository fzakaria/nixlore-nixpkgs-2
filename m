From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1-systemd: Add LVM2 support (+ test)
Date: Wed, 13 Apr 2022 21:27:10 +0000
Message-ID: <168302.rc849913206@nixpkgs.nixlore.dev>
In-Reply-To: <168302.rc849859434@nixpkgs.nixlore.dev>
References: <168302@nixpkgs.nixlore.dev> <168302.rc849859434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168302#discussion_r849913206
X-GitHub-Login: dasJ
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

Yeah they are just ignored.
But my idea was to get rid of their uses and assert that the options are not set to make sure people don't set these options in their local configs and being surprised they don't do anything anymore.
