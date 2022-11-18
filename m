From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claper: init at 1.1.1
Date: Fri, 18 Nov 2022 01:21:26 +0000
Message-ID: <201607.rc1025898497@nixpkgs.nixlore.dev>
In-Reply-To: <201607.patch.d00267454aae@nixpkgs.nixlore.dev>
References: <201607@nixpkgs.nixlore.dev> <201607.patch.d00267454aae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201607#discussion_r1025898497
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/claper.nix b/nixos/modules/services/web-apps/claper.nix
> @@ -0,0 +1,133 @@
> [...]
> +            PORT = cfg.server.port;
> +          };
> +
> +          path = [ pkgs.claper ]
> +            ++ optional cfg.database.postgres.setup config.services.postgresql.package;
> +          script = ''
> +            exec claper start
> +          '';

This should be ExecStart
