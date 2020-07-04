From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Sat, 04 Jul 2020 01:51:35 +0000
Message-ID: <92106.rc449728678@nixpkgs.nixlore.dev>
In-Reply-To: <92106.rc449322407@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev> <92106.rc449322407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#discussion_r449728678
X-GitHub-Login: ju1m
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

@aanderse if I symlink ˋsettings.jsonˋ to the Nix store, stopping Transmission emits this message: "Couldn't save temporary file "/nix/store/yvm6g083f25kx0k58kgsb040qf8k3ll4-settings.json.tmp.Wl4otP": Read-only file system", and thus does not save the changes done through the RPC clients, but since ˋsettings.jsonˋ is reset in the ˋpreStartˋ anyway even with a copy, this is the same than a symlink AFAIU. But @doronbehar's proposal would produce a file outside the Nix store anyway, I'll add it tomorrow.
