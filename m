From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mkdocs: move to python3Packages.mkdocs and 1.2.1 -> 1.2.3
Date: Mon, 24 Jan 2022 13:50:39 +0000
Message-ID: <156347.rc790761492@nixpkgs.nixlore.dev>
In-Reply-To: <156347.patch.ba480d77224a@nixpkgs.nixlore.dev>
References: <156347@nixpkgs.nixlore.dev> <156347.patch.ba480d77224a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156347#discussion_r790761492
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs/default.nix b/pkgs/development/python-modules/mkdocs/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +  };
> +
> +  patches = [
> +    # TODO: remove this patch on the next release
> +    # the upstream patch https://github.com/mkdocs/mkdocs/commit/c93fc91e4dc0ef33e2ea418aaa32b0584a8d354a.patch
> +    # should work, but doesn't because tox.ini doesn't apply cleanly
> +    # and fetchpatch with excludes doesn't seem to have any effect
> +    ./fix-tests-no-tox-ini.patch

If we don't need the tox changes we can use `fetchpatch` with `exclude` instead of vendoring the commit into nixpkgs.
