From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Mon, 26 Apr 2021 11:59:18 +0000
Message-ID: <119132.rc620228490@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc619925031@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc619925031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r620228490
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mobilizon.nix b/nixos/modules/services/web-apps/mobilizon.nix
> @@ -0,0 +1,358 @@
> [...]
> +    };
> +
> +    # Add the required PostgreSQL extensions to the local PostgreSQL server,
> +    # if local PostgreSQL is configured.
> +    systemd.services.mobilizon-postgresql = mkIf isLocalPostgres {
> +      description = "Mobilizon PostgreSQL setup";
> +
> +      after = [ "postgresql.service" ];

I'm not sure `requires` is needed here, since if postgresql is already enabled, and wanted by `multi-user.target`, so postgresql should start no matter what
