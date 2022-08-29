From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] timescaledb_toolkit: init at 1.14.0
Date: Mon, 29 Aug 2022 09:07:17 +0000
Message-ID: <186276.rc957070317@nixpkgs.nixlore.dev>
In-Reply-To: <186276@nixpkgs.nixlore.dev>
References: <186276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186276#discussion_r957070317
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgx/default.nix b/pkgs/development/tools/rust/cargo-pgx/default.nix
> @@ -1,25 +1,34 @@
> [...]
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ typetetris ];
> -  };
> -}
> +      passthru = {
> +        buildPgxExtension = import ./buildPgxExtension.nix {
> +          inherit cargo-pgx lib stdenv rustPlatform pkg-config Security runCommand rustc rustfmt;
> +        };

```suggestion
        buildPgxExtension = callPackage ./buildPgxExtension.nix { };
```
Also this function should probably be exposed in all-packages or rustPlatform maybe similar to buildRustPackage.
