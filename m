From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpkg: fix for git v2.38
Date: Sun, 16 Jul 2023 18:16:41 +0000
Message-ID: <243751.rc1264724338@nixpkgs.nixlore.dev>
In-Reply-To: <243751.rc1264669209@nixpkgs.nixlore.dev>
References: <243751@nixpkgs.nixlore.dev> <243751.rc1264669209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243751#discussion_r1264724338
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/build2/bpkg.nix b/pkgs/development/tools/build-managers/build2/bpkg.nix
> @@ -22,6 +22,15 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-3F4Pv8YX++cNa6aKhPM67mrt/5oE1IeoZUSmljHqBfI=";
>    };
>  
> +  patches = [
> +    # Patch git tests for git v2.38+
> +    # Remove when bumping to v0.16.0 or greater
> +    (fetchurl {

Ok I might have been unclear on this, I found this guideline (https://github.com/NixOS/nixpkgs/issues/240141) which says to use fetchpatch for github patches, so I'll switch it over.
