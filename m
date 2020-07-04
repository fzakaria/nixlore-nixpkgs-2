From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Sat, 04 Jul 2020 17:54:45 +0000
Message-ID: <92106.rc449792596@nixpkgs.nixlore.dev>
In-Reply-To: <92106.rc449457579@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev> <92106.rc449457579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#discussion_r449792596
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -104,47 +99,79 @@ in
> [...]
> +
> +      serviceConfig = {
> +        WorkingDirectory = cfg.home;
> +        ExecStart = "${pkgs.transmission}/bin/transmission-daemon -f --config-dir ${settingsDir}";
> +        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +        User = cfg.user;
> +        Group = cfg.group;
> +        UMask = "0002";

IMHO, hardening (especially network facing) services is important, and it's already done for a few services in Nixpkgs, like:
- `iodine`: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/iodine.nix#L140
- or `pppd`: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/pppd.nix#L90
