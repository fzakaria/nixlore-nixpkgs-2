From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Optimize Nix build CPU utilization with NIX_MAX_CORES
Date: Mon, 11 Oct 2021 19:08:34 +0000
Message-ID: <141266.rc726510623@nixpkgs.nixlore.dev>
In-Reply-To: <141266.patch.c39c2d68e6a8@nixpkgs.nixlore.dev>
References: <141266@nixpkgs.nixlore.dev> <141266.patch.c39c2d68e6a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141266#discussion_r726510623
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -659,14 +659,29 @@ unset _XDG_DATA_DIRS
>  export NIX_INDENT_MAKE=1
>  
>  
> +# Guess the optimal parallelism using the same formula as Ninja; return nothing
> +# if it can not be determined.  (Note that "make" ignores "-l" without value.)
> +guessParallelism() {
> +    local n=$(getconf _NPROCESSORS_ONLN 2>/dev/null || nproc 2>/dev/null || true)

shellcheck will be unhappy about this.
