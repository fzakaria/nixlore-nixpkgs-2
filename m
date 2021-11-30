From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: introduce several new options
Date: Tue, 30 Nov 2021 04:27:10 +0000
Message-ID: <147973.rc758921756@nixpkgs.nixlore.dev>
In-Reply-To: <147973.rc758917610@nixpkgs.nixlore.dev>
References: <147973@nixpkgs.nixlore.dev> <147973.rc758917610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147973#discussion_r758921756
X-GitHub-Login: aanderse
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

No, I believe we cannot. Too many potential references to artifacts outside the nix store, and what if you're building this on a different architecture?
