From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/davical: init
Date: Tue, 10 Aug 2021 12:46:49 +0000
Message-ID: <121406.rc685982578@nixpkgs.nixlore.dev>
In-Reply-To: <121406.patch.9ffafff0d527@nixpkgs.nixlore.dev>
References: <121406@nixpkgs.nixlore.dev> <121406.patch.9ffafff0d527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121406#discussion_r685982578
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/davical.nix b/nixos/modules/services/web-apps/davical.nix
> @@ -0,0 +1,236 @@
> [...]
> +    dbName = mkOption {
> +      type = types.str;
> +      default = "davical";
> +      description = "Database name";
> +    };
> +    # This is a user name in the database that DAViCal uses to create and manipulate the table stucture on initialization and upgrades.
> +    # This user doesn't have a password and is granted "trust" authorization using the postgres authentication configuration option.
> +    dbAdminUser = mkOption {

This option isn't required because you use the `postgres` user, which has full rights, anyways.
