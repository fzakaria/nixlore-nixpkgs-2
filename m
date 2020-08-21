From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/logrotate: switch `paths` option type from listOf to attrsOf
Date: Fri, 21 Aug 2020 02:31:36 +0000
Message-ID: <95809.rc474373966@nixpkgs.nixlore.dev>
In-Reply-To: <95809.rc474363625@nixpkgs.nixlore.dev>
References: <95809@nixpkgs.nixlore.dev> <95809.rc474363625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95809#discussion_r474373966
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -65,41 +106,63 @@ in
> [...]
> -          "/var/log/myapp/*.log" = {
> -            user = "myuser";
> -            group = "mygroup";
> -            rotate = "weekly";
> -            keep = 5;
> -          };
> -        };
> +        type = with types; attrsOf (submodule pathOpts);

This option hasn't been introduced in a stable release yet, so breaking change is fine.

Many options in `logrotate.conf` are single value without a key so I'm thinking using `settings` over `extraConfig` is more confusing than the value it brings. The `logrotate` format uses the last declared value in the case of duplicates so the compelling reasons to use an attribute set aren't there in my opinion.
