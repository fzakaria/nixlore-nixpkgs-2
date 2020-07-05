From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Sun, 05 Jul 2020 18:47:17 +0000
Message-ID: <92106.rc449907057@nixpkgs.nixlore.dev>
In-Reply-To: <92106.rc449322407@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev> <92106.rc449322407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#discussion_r449907057
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -104,47 +99,79 @@ in
> [...]
> -      serviceConfig.ExecStart = "${pkgs.transmission}/bin/transmission-daemon -f --port ${toString config.services.transmission.port} --config-dir ${settingsDir}";
> -      serviceConfig.ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> -      serviceConfig.User = cfg.user;
> -      serviceConfig.Group = cfg.group;
> -      # NOTE: transmission has an internal umask that also must be set (in settings.json)
> -      serviceConfig.UMask = "0002";
> +      preStart = ''
> +        cp -f ${settingsFile} '${cfg.home}/${settingsDir}/settings.json'

This is resolved.
