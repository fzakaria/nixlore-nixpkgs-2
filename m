From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prisma: package tests to validate binary interop
Date: Wed, 11 May 2022 22:09:20 +0000
Message-ID: <172563.rc870792678@nixpkgs.nixlore.dev>
In-Reply-To: <172563.patch.03651228c4bc@nixpkgs.nixlore.dev>
References: <172563@nixpkgs.nixlore.dev> <172563.patch.03651228c4bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172563#discussion_r870792678
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/package-tests/prisma.nix b/pkgs/development/node-packages/package-tests/prisma.nix
> @@ -0,0 +1,53 @@
> [...]
> +    # Create the database
> +    ${prisma}/bin/prisma db push --skip-generate > /dev/null
> +
> +    # The database file should exist and be a SQLite database
> +    ${pkgs.sqlite-interactive}/bin/sqlite3 prisma/test.db "SELECT id, b FROM A" > /dev/null
> +
> +    # Introspect the database
> +    ${prisma}/bin/prisma db pull > /dev/null

```suggestion
    prisma format > /dev/null

    # Create the database
    prisma db push --skip-generate > /dev/null

    # The database file should exist and be a SQLite database
    sqlite3 prisma/test.db "SELECT id, b FROM A" > /dev/null

    # Introspect the database
    prisma db pull > /dev/null
```
