From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keepalived: Add secrets support
Date: Sun, 08 Aug 2021 14:01:47 +0000
Message-ID: <128192.rc684779937@nixpkgs.nixlore.dev>
In-Reply-To: <128192.patch.bf7d05e64d11@nixpkgs.nixlore.dev>
References: <128192@nixpkgs.nixlore.dev> <128192.patch.bf7d05e64d11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128192#discussion_r684779937
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/keepalived/default.nix b/nixos/modules/services/networking/keepalived/default.nix
> @@ -282,16 +295,25 @@ in
> [...]
>          Type = "forking";
>          PIDFile = pidFile;
>          KillMode = "process";
> +        RuntimeDirectory = "keepalived";
> +        ExecStartPre = lib.optional (cfg.secretFile != null)
> +        (pkgs.writeShellScript "pre-start" ''
> +          umask 077
> +          export $(xargs < ${cfg.secretFile})

EnvironmentFile seems to be a good place to import these env vars.
