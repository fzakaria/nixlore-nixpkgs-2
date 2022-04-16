From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1-init: Set host id for ZFS
Date: Sat, 16 Apr 2022 20:36:52 +0000
Message-ID: <168965.rc851668655@nixpkgs.nixlore.dev>
In-Reply-To: <168965.patch.3396c96e4b88@nixpkgs.nixlore.dev>
References: <168965@nixpkgs.nixlore.dev> <168965.patch.3396c96e4b88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168965#discussion_r851668655
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -1383,16 +1392,8 @@ in
> [...]
> -            echo -ne "\x''${hi:0:2}\x''${hi:2:2}\x''${hi:4:2}\x''${hi:6:2}" > $out
> -          '' else ''
> -            echo -ne "\x''${hi:6:2}\x''${hi:4:2}\x''${hi:2:2}\x''${hi:0:2}" > $out
> -          ''}
> -        '';
> -      };
> +    environment.etc.hostid = mkIf (cfg.hostId != null) { source = hostidFile; };
> +    boot.initrd.systemd.contents."/etc/hostid" = mkIf (cfg.hostId != null) { source = hostidFile; };

What happens if `cfg.hostId != null`? I think you want `source = cfg.environment.etc.hostid`?
