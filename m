From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/davical: init
Date: Tue, 10 Aug 2021 12:41:31 +0000
Message-ID: <121406.rc685978457@nixpkgs.nixlore.dev>
In-Reply-To: <121406.patch.9ffafff0d527@nixpkgs.nixlore.dev>
References: <121406@nixpkgs.nixlore.dev> <121406.patch.9ffafff0d527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121406#discussion_r685978457
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/davical.nix b/nixos/modules/services/web-apps/davical.nix
> @@ -0,0 +1,236 @@
> [...]
> +    # This is a user name in the database that DAViCal uses to read and write to the database during regular operations.
> +    # This user don't have a password and is granted "trust" authorization using the postgres authentication configuration option
> +    dbAppUser = mkOption {
> +      type = types.str;
> +      default = "davical_app";
> +      description = "DAViCal database app user";
> +    };
> +    webAdminPass = mkOption {

Please remove this option as we do not want to encourage people to store passwords in the nix store. We're trying to (slowly) eliminate all these password options, so I don't want to add any new ones.

If someone really wants to shoot themselves in the foot the always have the option of writing:
```
services.davical.webAdminPassFile = pkgs.writeText "not-secure-at-all" "password-here";
```
