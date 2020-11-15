From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_10: rewrite
Date: Sun, 15 Nov 2020 13:13:54 +0000
Message-ID: <103783.rc523757060@nixpkgs.nixlore.dev>
In-Reply-To: <103783.patch.ba9d95ca8f5d@nixpkgs.nixlore.dev>
References: <103783@nixpkgs.nixlore.dev> <103783.patch.ba9d95ca8f5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103783#discussion_r523757060
X-GitHub-Login: Lucus16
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

Why is this assert here, rather than at the top where asserts are usually found?
