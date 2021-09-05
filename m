From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: simplify nix_build_core guess
Date: Sun, 05 Sep 2021 01:55:35 +0000
Message-ID: <136689.rc702351090@nixpkgs.nixlore.dev>
In-Reply-To: <136689.patch.25a37b789746@nixpkgs.nixlore.dev>
References: <136689@nixpkgs.nixlore.dev> <136689.patch.25a37b789746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136689#discussion_r702351090
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -660,15 +660,10 @@ export NIX_INDENT_MAKE=1
> [...]
> -    :
> -  else
> -    NIX_BUILD_CORES="1"
> -  fi
> +NIX_BUILD_CORES="${NIX_BUILD_CORES:-1}"
> +if ((NIX_BUILD_CORES <= 0 )); then
> +  guess=$(nproc 2>/dev/null || true)
> +  (( NIX_BUILD_CORES = guess <= 0 ? 1 : guess))

I’m not usually one to complain about whitespace style, but that’s the most inconsistent possible arrangement of spaces inside the `((…))` statements. ☺
```suggestion
if ((NIX_BUILD_CORES <= 0)); then
  guess=$(nproc 2>/dev/null || true)
  ((NIX_BUILD_CORES = guess <= 0 ? 1 : guess))
```
