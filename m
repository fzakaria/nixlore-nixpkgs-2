From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] privatebin: init at 1.5.2; nixos/privatebin: init, nixosTests.privatebin: init, pbincli: init at 0.3.5
Date: Mon, 04 Dec 2023 21:45:45 +0000
Message-ID: <234287.rc1414543593@nixpkgs.nixlore.dev>
In-Reply-To: <234287.patch.39510fd3ef27@nixpkgs.nixlore.dev>
References: <234287@nixpkgs.nixlore.dev> <234287.patch.39510fd3ef27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234287#discussion_r1414543593
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/privatebin.nix b/nixos/modules/services/web-apps/privatebin.nix
> @@ -0,0 +1,278 @@
> [...]
> +      };
> +    } else if autoDb == "pgsql" then {
> +      model.class = "Database";
> +      model_options.dsn = "pgsql:host=/run/postgresql;port=${toString config.services.postgresql.port};dbname=${user}";
> +    } else if autoDb == "sqlite" then {
> +      model.class = "Database";
> +      model_options.dsn = "sqlite:/var/lib/privatebin/data/db.sqlite3";
> +    } else {}

```suggestion
    };
```
there is no other option
