From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libertine: rename name to pname&version
Date: Sun, 02 Oct 2022 08:10:52 +0000
Message-ID: <193940.rc985198795@nixpkgs.nixlore.dev>
In-Reply-To: <193940.rc985197167@nixpkgs.nixlore.dev>
References: <193940@nixpkgs.nixlore.dev> <193940.rc985197167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193940#discussion_r985198795
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/libertine/default.nix b/pkgs/data/fonts/libertine/default.nix
> @@ -38,6 +41,9 @@ stdenv.mkDerivation {
>      install -m444 -Dt $out/share/texmf/fonts/map       *.map
>    '';
>  
> +  outputHashMode = "recursive";
> +  outputHash = "sha256-/uFOwccWksnShoOhCnhvNFQFswmupUyFiUNkgF/JuUw=";

I discovered `outputHash` while looking at how fonts are usually packaged. Right now on master there are 18 fonts (over 86 which are using mkDerivation) that are using an output hash.
I believe it was done for fonts because the output content does not change, even if input dependencies change.

*Edit: I asked the question on https://matrix.to/#/#dev:nixos.org: fixed-output derivations (using `outputHash`) won't get rebuilt when any of their build-time dependencies change.*

If you don't want a fixed outputHash, I can remove it!
