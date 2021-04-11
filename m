From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Sun, 11 Apr 2021 18:46:23 +0000
Message-ID: <119110.rc611229900@nixpkgs.nixlore.dev>
In-Reply-To: <119110.rc611189595@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev> <119110.rc611189595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#discussion_r611229900
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -0,0 +1,357 @@
> [...]
> +
> +    services.postgresql = lib.mkIf databaseActuallyCreateLocally {
> +      enable = true;
> +      ensureUsers = [{
> +        name = cfg.database.user;
> +        ensurePermissions = { "DATABASE ${cfg.database.name}" = "ALL PRIVILEGES"; };
> +      }];
> +      ensureDatabases = [ cfg.database.name ];

Thanks, update PR.
