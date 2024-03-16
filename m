From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.postgresql: fix build
Date: Sat, 16 Mar 2024 13:31:22 +0000
Message-ID: <228349.rc1527173982@nixpkgs.nixlore.dev>
In-Reply-To: <228349.patch.8d4a81b1851b@nixpkgs.nixlore.dev>
References: <228349@nixpkgs.nixlore.dev> <228349.patch.8d4a81b1851b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228349#discussion_r1527173982
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -103,6 +103,24 @@ let
> [...]
> +        url = "https://git.alpinelinux.org/aports/plain/main/postgresql14/disable-test-collate.icu.utf8.patch?id=56999e6d0265ceff5c5239f85fdd33e146f06cb7";
> +        hash = "sha256-pnl+wM3/IUyq5iJzk+h278MDA9R0GQXQX8d4wJcB2z4=";
> +      })
> +      (fetchpatch {
> +        url = "https://git.alpinelinux.org/aports/plain/main/postgresql14/icu-collations-hack.patch?id=56999e6d0265ceff5c5239f85fdd33e146f06cb7";
> +        hash = "sha256-Yb6lMBDqeVP/BLMyIr5rmR6OkaVzo68cV/+cL2LOe/M=";
> +      })
> +

@yu-re-ka @Ma27 could one of you explain why the "icu-collations-hack.patch" was introduced here?

This PR was supposed to fix `pkgsMusl.postgresql` building, because it was failing two tests. For this the other patch `disable-test-collate.icu.utf8.patch` was added. Understood.

But the lengthy text in `icu-collations-hack.patch` states:

> Since full ICU data is very big (30 MiB), **we have created a stripped down
variant** with only English locale (package icu-data-en, 2.6 MiB). It also
includes a subset of 18 collations that cover hundreds of languages.
> 
> When the cluster is initialized or `pg_import_system_collations()` is
called directly and **only icu-data-en (default) is installed**, the user
ends up with only und, en and en_GB ICU-based COLLATIONs. The user can
create missing COLLATIONs manually, but this a) is not expected nor
reasonable behaviour, b) it's not easy to find out for which locales
there's a collation available for.

(emphasis mine)

This is very specific to alpine trying to have a very small icu package. I don't think this applies for NixOS/nixpkgs at all.

I tested removing the icu-collations-hack.patch - all 5 versions still build just fine.
