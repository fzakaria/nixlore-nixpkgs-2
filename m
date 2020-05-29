From: "alexbiehl" <alexbiehl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.skein: init at 0.8.0
Date: Fri, 29 May 2020 05:41:29 +0000
Message-ID: <89099.rc432266218@nixpkgs.nixlore.dev>
In-Reply-To: <89099.rc432141964@nixpkgs.nixlore.dev>
References: <89099@nixpkgs.nixlore.dev> <89099.rc432141964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89099#discussion_r432266218
X-GitHub-Login: alexbiehl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skein/default.nix b/pkgs/development/python-modules/skein/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +    '';
> +
> +    outputHashMode = "recursive";
> +    outputHashAlgo = "sha256";
> +    outputHash = if stdenv.isLinux
> +      then "12f0q3444qw6y4f6qsa9540a0fz4cgi844zzi8z1phqn3k4dnl6v"
> +      else "0bjbwiv17cary1isxca0m2hsvgs1i5fh18z247h1hky73lnhbrz8";
> +

> I still don't see the value in defining the outputHash if nix is able to determine a derivation hash

The maven dependencies are not managed by nix. I think this derivation is really like a complex `fetchurl` that downloads stuff from the internet. I wouldn't want to use a fetchurl without an expected hash too. 

There are some examples in nixpkgs of the like. Most notably buildRustPackage which fetches dependencies from upstream and expects the user to provide hash to guarantee reproducibility.
