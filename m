From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prisma: init at 2.30.0
Date: Thu, 02 Sep 2021 09:51:31 +0000
Message-ID: <135934.rc700929900@nixpkgs.nixlore.dev>
In-Reply-To: <135934.patch.4ca64dba657e@nixpkgs.nixlore.dev>
References: <135934@nixpkgs.nixlore.dev> <135934.patch.4ca64dba657e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135934#discussion_r700929900
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/prisma-engines/default.nix b/pkgs/development/tools/database/prisma-engines/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  cargoPatches = [
> +    # Remove test from compilation targets:
> +    # they add time to an already long compilation and some fail out-of-the-box.
> +    ./no_tests.patch
> +  ];
> +
> +  # Use system openssl.
> +  OPENSSL_NO_VENDOR = 1;

This thing. When you compile for macOS, and want to use Microsoft SQL Server with Prisma, you need to be sure the binaries underneath link either statically or dynamically to OpenSSL. If the dependency `tiberius` links to Apple's Security Framework, it is guaranteed the Microsoft certificates will not work at all.

So, when building the following binaries:

- `query-engine`
- `query-engine-node-api`
- `migration-engine`
- `introspection-engine`

And the target is macOS, it is recommended to add a build flag `--features vendored-openssl`, so the SQL Server parts will work for the users.
