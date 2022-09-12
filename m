From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guile-modules: clean up various packages and add tests
Date: Mon, 12 Sep 2022 02:21:51 +0000
Message-ID: <189421.rc967939531@nixpkgs.nixlore.dev>
In-Reply-To: <189421.rc962313459@nixpkgs.nixlore.dev>
References: <189421@nixpkgs.nixlore.dev> <189421.rc962313459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189421#discussion_r967939531
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-gcrypt/default.nix b/pkgs/development/guile-modules/guile-gcrypt/default.nix
> @@ -34,6 +29,8 @@ stdenv.mkDerivation rec {
>    propagatedBuildInputs = [
>      libgcrypt
>    ];
> +  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];

We don't need to do that. Guile auto-compiling is intended for developers to make use of a global cache of compiled modules to speed up all throughout their Guile projects in their home directory. It's mainly used for interactive usage more than anything else.

Also, we're already compiling the schemes that are properly placed in the derivation output (`$out/lib/guile/2.2/site-ccache`) so the auto-compiling option is just getting in the way (or rather, a slight annoyance with the warnings it'll print in the build log).
