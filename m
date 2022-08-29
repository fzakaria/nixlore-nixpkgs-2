From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] timescaledb_toolkit: init at 1.14.0
Date: Mon, 29 Aug 2022 08:59:43 +0000
Message-ID: <186276.rc957063304@nixpkgs.nixlore.dev>
In-Reply-To: <186276.patch.5287f1446fbb@nixpkgs.nixlore.dev>
References: <186276@nixpkgs.nixlore.dev> <186276.patch.5287f1446fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186276#discussion_r957063304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgx/buildPgxExtension.nix b/pkgs/development/tools/rust/cargo-pgx/buildPgxExtension.nix
> @@ -0,0 +1,177 @@
> [...]
> +, postgresql
> +, ...
> +} @ args:
> +
> +assert lib.asserts.assertMsg ((args.installPhase or "") == "")
> +  "buildPgxExtensions overwrites the installPhase, so providing one is useless";
> +assert lib.asserts.assertMsg ((args.buildPhase or "") == "")
> +  "buildPgxExtensions overwrites the buildPhase, so providing one is useless";

```suggestion
assert lib.asserts.assertMsg ((args.installPhase or "") == "")
  "buildPgxExtensions overwrites the installPhase, so providing one does nothing";
assert lib.asserts.assertMsg ((args.buildPhase or "") == "")
  "buildPgxExtensions overwrites the buildPhase, so providing one does nothing";
```
