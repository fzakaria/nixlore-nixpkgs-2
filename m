From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Optimize Nix build CPU utilization with NIX_MAX_CORES
Date: Mon, 11 Oct 2021 19:16:17 +0000
Message-ID: <141266.rc726514369@nixpkgs.nixlore.dev>
In-Reply-To: <141266.rc726510135@nixpkgs.nixlore.dev>
References: <141266@nixpkgs.nixlore.dev> <141266.rc726510135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141266#discussion_r726514369
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -659,14 +659,29 @@ unset _XDG_DATA_DIRS
> [...]
> +        else
> +            expr "$n" + 2
> +        fi
> +    fi
> +}
> +
> +# NIX_MAX_CORES is the optimal load average (when known).
> +: ${NIX_MAX_CORES=$(guessParallelism)}

Prevents contents of $NIX_MAX_CORES from being executed as a bash statement
