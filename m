From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ferretdb: init
Date: Fri, 12 May 2023 11:45:06 +0000
Message-ID: <231138.rc1192261179@nixpkgs.nixlore.dev>
In-Reply-To: <231138.patch.f6ba822952b8@nixpkgs.nixlore.dev>
References: <231138@nixpkgs.nixlore.dev> <231138.patch.f6ba822952b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231138#discussion_r1192261179
X-GitHub-Login: yu-re-ka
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

I'm unsure about this being set on a global level. Can we set it just for one database?
