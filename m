From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pixelfed: init at 0.11.5, module, tests
Date: Mon, 27 Mar 2023 09:55:37 +0000
Message-ID: <207194.rc1149074457@nixpkgs.nixlore.dev>
In-Reply-To: <207194.rc1148684842@nixpkgs.nixlore.dev>
References: <207194@nixpkgs.nixlore.dev> <207194.rc1148684842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207194#discussion_r1149074457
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

Subsequent updates of the server won't run the migrations automatically, the server will potentially fail because of a migration check and an admin has to intervene to do migrations reading the required release notes.
