From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lxd: cleanup and misc fixes
Date: Sun, 28 Feb 2021 12:23:08 +0000
Message-ID: <114648.rc584287608@nixpkgs.nixlore.dev>
In-Reply-To: <114648.patch.b9dc818bd55e@nixpkgs.nixlore.dev>
References: <114648@nixpkgs.nixlore.dev> <114648.patch.b9dc818bd55e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114648#discussion_r584287608
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxd.nix b/nixos/modules/virtualisation/lxd.nix
> @@ -81,40 +81,58 @@ in {
> [...]
>        description = "LXD Container Management Daemon";
>  
>        wantedBy = [ "multi-user.target" ];
> -      after = [ "systemd-udev-settle.service" ];
> -
> -      path = lib.optional config.boot.zfs.enabled config.boot.zfs.package;
> +      after = [ "network-online.target" "lxcfs.service" ];
> +      requires = [ "network-online.target" "lxd.socket"  "lxcfs.service" ];

Since lxcfs is optional, does it work correctly with `virtualisation.lxc.lxcfs.enable = false;`?
