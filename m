From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] structured attrs: prefer `NIX_ATTRS_*_FILE` over `.attrs.*`
Date: Mon, 02 Oct 2023 09:08:37 +0000
Message-ID: <257919.rc1342448383@nixpkgs.nixlore.dev>
In-Reply-To: <257919.patch.53c5f0841512@nixpkgs.nixlore.dev>
References: <257919@nixpkgs.nixlore.dev> <257919.patch.53c5f0841512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257919#discussion_r1342448383
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -16,29 +16,15 @@ if (( "${NIX_DEBUG:-0}" >= 6 )); then
> [...]
> -    __structuredAttrs=
> -fi
>  
> -if [ -n "$__structuredAttrs" ]; then
>      for outputName in "${!outputs[@]}"; do
>          # ex: out=/nix/store/...
>          export "$outputName=${outputs[$outputName]}"
>      done

Shouldn't this still be conditional on structuredAttrs? Nix will set the output name environment variables itself, and in fact I don't think we'll have an associative array `outputs` in the non-structuredAttrs scenario?

EDIT: misread, I see it's just covered by the previous `if` now.
