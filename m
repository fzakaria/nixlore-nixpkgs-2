From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodePackages.prisma: 4.13.0 -> 5.0.0
Date: Mon, 17 Jul 2023 10:50:42 +0000
Message-ID: <243100.c1637878415@nixpkgs.nixlore.dev>
In-Reply-To: <243100@nixpkgs.nixlore.dev>
References: <243100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243100#issuecomment-1637878415
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this on NixOS, turns out that without `PRISMA_MIGRATION_ENGINE_BINARY` env var Prisma CLI still tries to modify its own directory where it downloads the engines even though `PRISMA_SCHEMA_ENGINE_BINARY` is set:

```
Error: Can't write to /nix/store/1q4ky0y9n112qrj4apn15x3p229f1fsy-prisma-5.0.0/lib/node_modules/prisma/node_modules/@prisma/engines please make sure you install "prisma" with the right permissions.
```

Setting both `PRISMA_SCHEMA_ENGINE_BINARY` and `PRISMA_MIGRATION_ENGINE_BINARY` fixes this, but expectedly prints a deprecation warning:

```
prisma:warn Both PRISMA_SCHEMA_ENGINE_BINARY and PRISMA_MIGRATION_ENGINE_BINARY are specified, PRISMA_SCHEMA_ENGINE_BINARY takes precedence. PRISMA_MIGRATION_ENGINE_BINARY is deprecated.
```

I think this is fine as a workaround for now since there's unfortunately already a bunch of warnings anyway on NixOS that are useless and/or wrong, even in the current version on `master` and `nixpkgs-unstable`:

```
prisma:warn Prisma failed to detect the libssl/openssl version to use, and may not work as expected. Defaulting to "openssl-1.1.x".
Please manually install OpenSSL and try installing Prisma again.
Warning Precompiled engine files are not available for nixos.
prisma:warn Prisma failed to detect the libssl/openssl version to use, and may not work as expected. Defaulting to "openssl-1.1.x".
Please manually install OpenSSL and try installing Prisma again.
```

I'll open an issue for us upstream, and once this is fixed in a future version, we can remove the deprecated env var from `postInstall` here.
