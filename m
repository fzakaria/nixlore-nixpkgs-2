From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Sun, 05 Jul 2020 18:33:53 +0000
Message-ID: <92106.rc449905896@nixpkgs.nixlore.dev>
In-Reply-To: <92106.rc449457579@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev> <92106.rc449457579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#discussion_r449905896
X-GitHub-Login: doronbehar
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

Awesome :rocket:. Thank you.
