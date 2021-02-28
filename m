From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lxd: cleanup and misc fixes
Date: Sun, 28 Feb 2021 12:25:52 +0000
Message-ID: <114648.rc584287970@nixpkgs.nixlore.dev>
In-Reply-To: <114648.patch.b9dc818bd55e@nixpkgs.nixlore.dev>
References: <114648@nixpkgs.nixlore.dev> <114648.patch.b9dc818bd55e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114648#discussion_r584287970
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxd.nix b/nixos/modules/virtualisation/lxd.nix
> @@ -81,40 +81,58 @@ in {
> [...]
> -        mkdir -m 0755 -p /var/lib/lxc/rootfs
> -      '';
> +      path = optional cfg.zfsSupport config.boot.zfs.package;
>  
>        serviceConfig = {
>          ExecStart = "@${cfg.package}/bin/lxd lxd --group lxd";
> -        Type = "simple";
> +        ExecStartPost = "${cfg.package}/bin/lxd waitready --timeout=600";

Could you make this timeout configurable?
