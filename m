From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add lotide, hitide and service definitions for both
Date: Thu, 24 Dec 2020 14:11:46 +0000
Message-ID: <107505.rc548540897@nixpkgs.nixlore.dev>
In-Reply-To: <107505.patch.8533f37963ca@nixpkgs.nixlore.dev>
References: <107505@nixpkgs.nixlore.dev> <107505.patch.8533f37963ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107505#discussion_r548540897
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lotide.nix b/nixos/modules/services/web-apps/lotide.nix
> @@ -0,0 +1,104 @@
> [...]
> +      type = types.package;
> +      description = "lotide package to use.";
> +    };
> +
> +    databaseUrl = mkOption {
> +      default = null;
> +      type = types.string;
> +      description = "Credentials for database connection.";

Please explain that this option should only ever be used if `hitide` is to connect to a local database without a password (socket authentication) because the password will be stored in the nix store and that is a bad idea. Please promote the user to provide an `EnvironmentFile` friendly file containing the password, like so:
```
$ cat /run/secrets/hitide
DATABASE_URL=postgresql://user:passwort@somehost:5432/databasename
```

Please use an example that does not include a password.
