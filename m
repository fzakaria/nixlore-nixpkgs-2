From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] structured attrs: prefer `NIX_ATTRS_*_FILE` over `.attrs.*`
Date: Wed, 04 Oct 2023 15:24:51 +0000
Message-ID: <257919.rc1346069458@nixpkgs.nixlore.dev>
In-Reply-To: <257919.rc1342022086@nixpkgs.nixlore.dev>
References: <257919@nixpkgs.nixlore.dev> <257919.rc1342022086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257919#discussion_r1346069458
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -16,29 +16,15 @@ if (( "${NIX_DEBUG:-0}" >= 6 )); then
> [...]
> -    # https://github.com/NixOS/nix/commit/27ce722
> -    if [[ -n "${ATTRS_JSON_FILE:-}" ]]; then
> -        export NIX_ATTRS_JSON_FILE="$ATTRS_JSON_FILE"
> -    fi
> -
> -    if [[ -n "${ATTRS_SH_FILE:-}" ]]; then
> -        export NIX_ATTRS_SH_FILE="$ATTRS_SH_FILE"
> -    fi

Right, seems like I got indeed fooled with the diff! The workaround code for `NIX_ATTRS_*_FILE` being empty seems to be in place still, so this should be unproblematic for Nix 2.3.
