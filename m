From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-direnv: fix NIX_BIN_PREFIX substitution in built direnvrc
Date: Wed, 03 Mar 2021 07:04:32 +0000
Message-ID: <114622.rc586164425@nixpkgs.nixlore.dev>
In-Reply-To: <114622.rc584597612@nixpkgs.nixlore.dev>
References: <114622@nixpkgs.nixlore.dev> <114622.rc584597612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114622#discussion_r586164425
X-GitHub-Login: Mic92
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

I currently don't see a use case for fallbacks. If you want to override nix, than you can do so by overriding it in the inputs of this derivation.
