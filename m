From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: add support for reload
Date: Mon, 24 Apr 2023 13:24:04 +0000
Message-ID: <217536.rc1175279412@nixpkgs.nixlore.dev>
In-Reply-To: <217536.rc1115306453@nixpkgs.nixlore.dev>
References: <217536@nixpkgs.nixlore.dev> <217536.rc1115306453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217536#discussion_r1175279412
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -303,13 +326,16 @@ in
> [...]
> +      in {
>          # https://www.freedesktop.org/software/systemd/man/systemd.service.html#ExecStart=
>          # If the empty string is assigned to this option, the list of commands to start is reset, prior assignments of this option will have no effect.
> -        ExecStart = [ "" ''${cfg.package}/bin/caddy run --config ${cfg.configFile} ${optionalString (cfg.adapter != null) "--adapter ${cfg.adapter}"} ${optionalString cfg.resume "--resume"}'' ];
> -        ExecReload = [ "" ''${cfg.package}/bin/caddy reload --config ${cfg.configFile} ${optionalString (cfg.adapter != null) "--adapter ${cfg.adapter}"} --force'' ];
> -        ExecStartPre = ''${cfg.package}/bin/caddy validate --config ${cfg.configFile} ${optionalString (cfg.adapter != null) "--adapter ${cfg.adapter}"}'';
> +        ExecStart = [ "" ''${cfg.package}/bin/caddy run --config ${configPath} ${optionalString (cfg.adapter != null) "--adapter ${cfg.adapter}"} ${optionalString cfg.resume "--resume"}'' ];
> +        ExecReload = [ "" validateCommand ''${cfg.package}/bin/caddy reload --config ${configPath} ${optionalString (cfg.adapter != null) "--adapter ${cfg.adapter}"} --force'' ];

Why do we need that `validateCommand` at all?
Both `caddy reload` and `caddy run` will print "proper" errors, when an invalid config is passed.

An invalid config passed to a running instance via `caddy reload` will get rejected and that instance continues to use the previous config.
There is no risk associated with it.
