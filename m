From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_10: rewrite
Date: Sun, 15 Nov 2020 21:13:11 +0000
Message-ID: <103783.rc523814511@nixpkgs.nixlore.dev>
In-Reply-To: <103783.rc523757060@nixpkgs.nixlore.dev>
References: <103783@nixpkgs.nixlore.dev> <103783.rc523757060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103783#discussion_r523814511
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.0.nix b/pkgs/development/compilers/julia/1.0.nix
> @@ -1,9 +1,210 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake curl gfortran m4 makeWrapper patchelf perl python2 which ];
> +  # cmake is only used to build the bundled deps
> +  dontUseCmakeConfigure = true;
> +
> +  # We assert that compatible blas and lapack are used.
> +  buildInputs = assert (blas.isILP64 == lapack.isILP64); [

Good question. It might be a bit hard to explain: https://github.com/NixOS/nixpkgs/pull/94892#discussion_r471110250
