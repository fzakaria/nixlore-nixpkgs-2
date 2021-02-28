From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lxd: cleanup and misc fixes
Date: Sun, 28 Feb 2021 12:42:33 +0000
Message-ID: <114648.rc584290011@nixpkgs.nixlore.dev>
In-Reply-To: <114648.rc584287608@nixpkgs.nixlore.dev>
References: <114648@nixpkgs.nixlore.dev> <114648.rc584287608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114648#discussion_r584290011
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

Optionally we could force-enable `lxcfs` (via `mkDefault`), because most users _probably_ expect `lxd` + `lxcfs` as a combo.

Edit: nevermind, I didn't notice the reply; no issue here, then!
