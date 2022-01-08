From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtr-exporter: init at 0.1.0 (3ce854a5)
Date: Sat, 08 Jan 2022 13:06:08 +0000
Message-ID: <153987.rc780667383@nixpkgs.nixlore.dev>
In-Reply-To: <153987.patch.7d988867ffbd@nixpkgs.nixlore.dev>
References: <153987@nixpkgs.nixlore.dev> <153987.patch.7d988867ffbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153987#discussion_r780667383
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mtr-exporter.nix b/nixos/modules/services/networking/mtr-exporter.nix
> @@ -0,0 +1,77 @@
> [...]
> +          -mtr ${cfg.mtrPackage}/bin/mtr \
> +          -schedule '@every ${toString cfg.interval}s' \
> +          -bind ${escapeShellArg cfg.address}:${toString cfg.port} \
> +          -- \
> +          ${escapeShellArgs (cfg.mtrFlags ++ [ cfg.target ])}
> +      '';
> +      wantedBy = [ "multi-user.target" ];
> +      requires = [ "network.target" ];

an `after` for each `requires` is usually also a good idea to ensure proper sequencing
