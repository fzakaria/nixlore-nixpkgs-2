From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pytest-forked: 1.4.0 -> 1.6.0
Date: Mon, 20 Feb 2023 21:21:25 +0000
Message-ID: <216104.rc1112327864@nixpkgs.nixlore.dev>
In-Reply-To: <216104.patch.c8d7452cedac@nixpkgs.nixlore.dev>
References: <216104@nixpkgs.nixlore.dev> <216104.patch.c8d7452cedac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216104#discussion_r1112327864
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-forked/default.nix b/pkgs/development/python-modules/pytest-forked/default.nix
> @@ -1,38 +1,37 @@
> [...]
> -    (fetchpatch {
> -      url = "https://github.com/pytest-dev/pytest-forked/commit/de584eda15df6db7912ab6197cfb9ff23024ef23.patch";
> -      hash = "sha256-VLE32xZRwFK0nEgCWuSoMW/yyFHEURtNFU9Aa9haLhk=";
> -    })
> +  nativeBuildInputs = [
> +    setuptools
> +    setuptools-scm
> +    wheel

For some reason we never need `wheel`, even if it is specified in `build-system`.
