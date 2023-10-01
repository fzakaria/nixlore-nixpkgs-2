From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] structured attrs: prefer `NIX_ATTRS_*_FILE` over `.attrs.*`
Date: Sun, 01 Oct 2023 11:02:52 +0000
Message-ID: <257919.rc1342117941@nixpkgs.nixlore.dev>
In-Reply-To: <257919.rc1342022086@nixpkgs.nixlore.dev>
References: <257919@nixpkgs.nixlore.dev> <257919.rc1342022086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257919#discussion_r1342117941
X-GitHub-Login: Ma27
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

@sternenseemann first of all sorry, I've seen that you were the author of that change and I intended to request a review from you, but I somehow forgot to add you to the list of reviewers. :facepalm: 

> just use ATTRS_SH_FILE and ATTRS_JSON_FILE as in this removed snippet

I added those in https://github.com/NixOS/nix/commit/3944a120ec6986c723bf36bfade9b331dd4af68a and AFAICS this never reached 2.3. More context is in https://github.com/NixOS/nixpkgs/pull/257919/commits/6884aba7363b1b4f2028a8a69976dd2cf55a5721.
