From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: simplify nix_build_core guess
Date: Sun, 05 Sep 2021 01:03:39 +0000
Message-ID: <136689.rc702347027@nixpkgs.nixlore.dev>
In-Reply-To: <136689.rc702313266@nixpkgs.nixlore.dev>
References: <136689@nixpkgs.nixlore.dev> <136689.rc702313266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136689#discussion_r702347027
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -660,15 +660,11 @@ export NIX_INDENT_MAKE=1
> [...]
> -  else
> -    NIX_BUILD_CORES="1"
> -  fi
> +NIX_BUILD_CORES="${NIX_BUILD_CORES:-1}"
> +if ((NIX_BUILD_CORES <= 0 )); then
> +  GUESS=$(nproc 2>/dev/null || true)
> +  NUMERIC_GUESS="${GUESS//[^0-9]/}"
> +  NIX_BUILD_CORES="${NUMERIC_GUESS:-1}"

I like it! Let me test quickly.
