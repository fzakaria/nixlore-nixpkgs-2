From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Tue, 28 Mar 2023 23:26:21 +0000
Message-ID: <169116.rc1151244993@nixpkgs.nixlore.dev>
In-Reply-To: <169116.patch.dd392d7c7694@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.patch.dd392d7c7694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1151244993
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -359,6 +405,45 @@ in {
> [...]
> +      '';
> +
> +      "modules-load.d/nixos.conf".text = concatStringsSep "\n" config.boot.initrd.kernelModules;
> +
> +      "passwd".text = ''
> +        ${lib.concatStringsSep "\n" (lib.mapAttrsToList (n: { uid, group }: let
> +          g = cfg.groups.${group};
> +        in "${n}:x:${toString uid}:${toString g.gid}:::") cfg.users)}

The emergency shell complains `Could not chdir to home directory : No such file or directory, Logging in with home = "/"`
Set root account home to  '/root', and other accounts to '/var/empty'?
