From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pixelfed: init at 0.11.5, module, tests
Date: Wed, 19 Apr 2023 06:31:53 +0000
Message-ID: <207194.rc1170865296@nixpkgs.nixlore.dev>
In-Reply-To: <207194.rc1148684842@nixpkgs.nixlore.dev>
References: <207194@nixpkgs.nixlore.dev> <207194.rc1148684842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207194#discussion_r1170865296
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
> @@ -0,0 +1,472 @@
> [...]
> +
> +      database = {
> +        createLocally = mkEnableOption
> +          (lib.mdDoc "a local database using UNIX socket authentication") // {
> +            default = true;
> +          };
> +        automaticMigrations = mkEnableOption
> +          (lib.mdDoc "automatic migrations for database schema and data");

> thats something for an RFC

sure

> sure it is not perfect but doing this for one service just creates confusion and makes this one service work rather different from all other services we have.

uncertain that all services are doing it IIRC, I experienced some services where there was no auto migrations.

Anyway, I can settle for enabling it auto.
