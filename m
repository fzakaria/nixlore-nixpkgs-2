From: "Rampoina" <Rampoina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kobodeluxe: fix game being stuck in the pause state
Date: Sun, 30 Apr 2023 12:09:06 +0000
Message-ID: <226299.rc1181220246@nixpkgs.nixlore.dev>
In-Reply-To: <226299.rc1181061481@nixpkgs.nixlore.dev>
References: <226299@nixpkgs.nixlore.dev> <226299.rc1181061481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226299#discussion_r1181220246
X-GitHub-Login: Rampoina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/kobodeluxe/default.nix b/pkgs/games/kobodeluxe/default.nix
> @@ -9,23 +9,33 @@ stdenv.mkDerivation rec {
> [...]
>    patches = [
> -    (fetchpatch {
> +    (fetchpatch { # Fixes a build failure: error const enemy kind pipe2 redeclared as different kind of symbol
>        url = "https://sources.debian.org/data/main/k/${pname}/${version}-10/debian/patches/04_enemies-pipe-decl.patch";
>        sha256 = "sha256-myMhB7+7y6EeD+xIfeHTbJPLrulyQmzpTxuNX1azpSY=";
>      })
> -    (fetchpatch {
> +    (fetchpatch { # Fixes the game being stuck in the pause state

done
