From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redis: misc module changes
Date: Wed, 09 Nov 2022 19:26:23 +0000
Message-ID: <200319.rc1018332720@nixpkgs.nixlore.dev>
In-Reply-To: <200319.patch.bc4e9a890c54@nixpkgs.nixlore.dev>
References: <200319@nixpkgs.nixlore.dev> <200319.patch.bc4e9a890c54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200319#discussion_r1018332720
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -347,16 +347,24 @@ in {
> [...]
> -              cat ${escapeShellArg conf.requirePassFile}
> -            } >>/run/${redisName name}/redis.conf
> -          '')
> -        )];
> +        ExecStart = "${cfg.package}/bin/redis-server /var/lib/${redisName name}/redis.conf ${escapeShellArgs conf.extraParams}";
> +        ExecStartPre = "+"+pkgs.writeShellScript "${redisName name}-prep-conf" (let
> +          redisConfVar = "/var/lib/${redisName name}/redis.conf";
> +          redisConfRun = "/run/${redisName name}/pass.conf";

Calling it `nixos.conf` would be more appropriate.
