From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pyeapi: fix Python 3.10 support
Date: Mon, 02 May 2022 14:17:15 +0000
Message-ID: <171225.rc862884969@nixpkgs.nixlore.dev>
In-Reply-To: <171225.patch.ebaa5279daf3@nixpkgs.nixlore.dev>
References: <171225@nixpkgs.nixlore.dev> <171225.patch.ebaa5279daf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171225#discussion_r862884969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyeapi/default.nix b/pkgs/development/python-modules/pyeapi/default.nix
> @@ -22,21 +22,44 @@ buildPythonPackage rec {
> [...]
> +
> +  postPatch = ''
> +    # https://github.com/arista-eosplus/pyeapi/pull/223
> +    substituteInPlace test/unit/test_utils.py \
> +      --replace "collections.Iterable" "collections.abc.Iterable"
> +    substituteInPlace pyeapi/api/abstract.py \
> +      --replace "from collections" "from collections.abc"
> +  '';

Please fetch https://github.com/arista-eosplus/pyeapi/pull/223/commits/cc9c584e4a3167e3c1624cccb6bc0d9c9bcdbc1c and ingore .github/workflows/ci.yml
