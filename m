From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add daedalus
Date: Tue, 07 Dec 2021 17:02:30 +0000
Message-ID: <148354.rc764195058@nixpkgs.nixlore.dev>
In-Reply-To: <148354.rc761627308@nixpkgs.nixlore.dev>
References: <148354@nixpkgs.nixlore.dev> <148354.rc761627308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148354#discussion_r764195058
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/daedalus/default.nix b/pkgs/applications/blockchains/daedalus/default.nix
> @@ -0,0 +1,8 @@
> +{ fetchFromGitHub, lib }:
> +
> +(import (fetchFromGitHub {
> +  owner = "input-output-hk";
> +  repo = "daedalus";
> +  rev = "1ae99357a794fb73e78852abc984c3e5cd37d6bf";
> +  sha256 = "QBYvDDsvLnWx0mv9wCLtM0RkUEaSuGFXnimR0v+ciFI=";
> +}) { }).daedalus

Daedalus uses haskell.nix, so IIUC we would have to replace that with plain Nixpkgs - which would be a significant undertaking I believe.

Alternatively, we could create a derivation that just wraps their pre-built binaries at https://daedaluswallet.io/en/download/ ... just like we do for some non-open-source apps like http://obsidian.md and proprietary browsers like Opera and Vivaldi.
