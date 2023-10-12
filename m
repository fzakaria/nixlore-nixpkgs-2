From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ferretdb: init
Date: Thu, 12 Oct 2023 17:25:52 +0000
Message-ID: <231138.rc1357157713@nixpkgs.nixlore.dev>
In-Reply-To: <231138.rc1192261179@nixpkgs.nixlore.dev>
References: <231138@nixpkgs.nixlore.dev> <231138.rc1192261179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231138#discussion_r1357157713
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/ferretdb.nix b/nixos/modules/services/databases/ferretdb.nix
> @@ -0,0 +1,97 @@
> [...]
> +        ensureDatabases = [ "ferretdb" ];
> +        ensureUsers = [{
> +          name = cfg.user;
> +          ensurePermissions."DATABASE ferretdb" = "ALL PRIVILEGES";
> +        }];
> +      };
> +
> +      systemd.services.postgresql.environment.LC_ALL = "en_US.UTF-8";

I actually removed all references to `postgresql`. `ferretdb` now has several handlers and I believe the user should configure it themselves. I only kept a default on `sqlite` because then it works out of the box.
