From: "cmcaine" <cmcaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init at 1.5
Date: Wed, 04 Nov 2020 11:09:30 +0000
Message-ID: <101933.rc517267390@nixpkgs.nixlore.dev>
In-Reply-To: <101933.rc514580275@nixpkgs.nixlore.dev>
References: <101933@nixpkgs.nixlore.dev> <101933.rc514580275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101933#discussion_r517267390
X-GitHub-Login: cmcaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.5.nix b/pkgs/development/compilers/julia/1.5.nix
> @@ -0,0 +1,163 @@
> [...]
> +    # LibGit2 fails with a weird error, so we skip it as well now
> +    rm stdlib/LibGit2/test/runtests.jl && touch stdlib/LibGit2/test/runtests.jl
> +    sed -e 's/Invalid Content-Type:/invalid Content-Type:/g' -i ./stdlib/LibGit2/test/libgit2.jl
> +    sed -e 's/Failed to resolve /failed to resolve /g' -i ./stdlib/LibGit2/test/libgit2.jl
> +  '';
> +
> +  buildInputs = [
> +    arpack fftw fftwSinglePrec gmp libgit2 libunwind mpfr

Deffo should not use system GMP.
