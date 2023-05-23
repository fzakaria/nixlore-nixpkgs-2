From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: fix build on aarch64-linux
Date: Tue, 23 May 2023 19:50:33 +0000
Message-ID: <233579.rc1202917875@nixpkgs.nixlore.dev>
In-Reply-To: <233579.patch.12f7d7792930@nixpkgs.nixlore.dev>
References: <233579@nixpkgs.nixlore.dev> <233579.patch.12f7d7792930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233579#discussion_r1202917875
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
> @@ -107,6 +107,9 @@ buildPythonPackage rec {
>      "tests/nn_test.py"
>      "tests/random_test.py"
>      "tests/sparse_test.py"
> +  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
> +    # RuntimeWarning: invalid value encountered in cast
> +    "tests/lax_test.py"

why is this change necessary? aarch64-darwin was building fine previously
