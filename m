From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: introduce several new options
Date: Tue, 30 Nov 2021 04:13:49 +0000
Message-ID: <147973.rc758917610@nixpkgs.nixlore.dev>
In-Reply-To: <147973.patch.81a67a3353b0@nixpkgs.nixlore.dev>
References: <147973@nixpkgs.nixlore.dev> <147973.patch.81a67a3353b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147973#discussion_r758917610
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -111,82 +66,195 @@ in
> [...]
>          # https://www.freedesktop.org/software/systemd/man/systemd.service.html#ExecStart=
>          # If the empty string is assigned to this option, the list of commands to start is reset, prior assignments of this option will have no effect.
> -        ExecStart = [ "" "${cfg.package}/bin/caddy run ${optionalString cfg.resume "--resume"} --config ${configJSON}" ];
> -        ExecReload = [ "" "${cfg.package}/bin/caddy reload --config ${configJSON}" ];
> +        ExecStart = [ "" "${cfg.package}/bin/caddy run --config ${cfg.configFile} --adapter ${cfg.adapter} ${optionalString cfg.resume "--resume"}" ];
> +        ExecReload = [ "" "${cfg.package}/bin/caddy reload --config ${cfg.configFile} --adapter ${cfg.adapter}" ];
> 
> +        ExecStartPre = "${cfg.package}/bin/caddy validate --config ${cfg.configFile} --adapter ${cfg.adapter}";

Can we validate at build time rather than on startPre?
I personally find it annoying when you've built everything and something fails at runtime.
Perhaps we can do it in the same step as the formatting ?
