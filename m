From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-direnv: fix NIX_BIN_PREFIX substitution in built direnvrc
Date: Mon, 01 Mar 2021 10:25:38 +0000
Message-ID: <114622.rc584597612@nixpkgs.nixlore.dev>
In-Reply-To: <114622.patch.d81d591d13df@nixpkgs.nixlore.dev>
References: <114622@nixpkgs.nixlore.dev> <114622.patch.d81d591d13df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114622#discussion_r584597612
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

On the second thought it might be actually a bad idea to use nix stable here because it will prevent nixFlakes user to use `use flake` as it hard codes the nix version. I don't see any downside into the other direction.
