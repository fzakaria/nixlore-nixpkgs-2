From: "aaschmid" <aaschmid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-direnv: fix NIX_BIN_PREFIX substitution in built direnvrc
Date: Mon, 01 Mar 2021 10:48:29 +0000
Message-ID: <114622.rc584612432@nixpkgs.nixlore.dev>
In-Reply-To: <114622.rc584597612@nixpkgs.nixlore.dev>
References: <114622@nixpkgs.nixlore.dev> <114622.rc584597612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114622#discussion_r584612432
X-GitHub-Login: aaschmid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nix-direnv/default.nix b/pkgs/tools/misc/nix-direnv/default.nix
> @@ -14,9 +14,8 @@ stdenv.mkDerivation rec {
>    # Substitute instead of wrapping because the resulting file is
>    # getting sourced, not executed:
>    postPatch = ''
> -    substituteInPlace direnvrc \
> -      --replace "\''${NIX_BIN_PREFIX:-}" "\''${NIX_BIN_PREFIX:-${nix}/bin/}" \
> -      --replace "grep" "${gnugrep}/bin/grep"
> +    sed -i "1a NIX_BIN_PREFIX=${nix}/bin/" direnvrc

What does that mean concrete? Using `nixFlakes` instead?

IMHO the old approach with the replacement would avoid this as it searches for the correct `nix` implementation and only if it is not found, it will use the `nix` package as fallback, right?
