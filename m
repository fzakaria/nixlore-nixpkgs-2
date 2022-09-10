From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guile-modules: clean up various packages and add tests
Date: Sat, 10 Sep 2022 20:50:32 +0000
Message-ID: <189421.rc967701610@nixpkgs.nixlore.dev>
In-Reply-To: <189421.rc962313459@nixpkgs.nixlore.dev>
References: <189421@nixpkgs.nixlore.dev> <189421.rc962313459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189421#discussion_r967701610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-gcrypt/default.nix b/pkgs/development/guile-modules/guile-gcrypt/default.nix
> @@ -34,6 +29,8 @@ stdenv.mkDerivation rec {
>    propagatedBuildInputs = [
>      libgcrypt
>    ];
> +  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];

That read to me like we want to add ``export HOME=$(mktemp -d)`` rather than disabling compiling the schemes or am I missing something else?

and fair point with the tests. Since all the PRs handle a very similar topic I would prefer to combine them all into one. Preferable this one.
