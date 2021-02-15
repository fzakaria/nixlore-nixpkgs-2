From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_bootstrap: remove top-level attribute
Date: Mon, 15 Feb 2021 19:26:38 +0000
Message-ID: <113113.rc576387682@nixpkgs.nixlore.dev>
In-Reply-To: <113113.rc576368316@nixpkgs.nixlore.dev>
References: <113113@nixpkgs.nixlore.dev> <113113.rc576368316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113113#discussion_r576387682
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/bootstrap.nix b/pkgs/development/compilers/go/bootstrap.nix
> @@ -0,0 +1,17 @@
> +{ stdenv, srcOnly, fetchurl, callPackage, Security }:
> +
> +let
> +go_bootstrap = if stdenv.isAarch64 then
> +  srcOnly {
> +    name = "go-1.8-linux-arm64-bootstrap";
> +    src = fetchurl {
> +      url = "https://cache.xor.us/go-1.8-linux-arm64-bootstrap.tar.xz";

This was partially discussed in #110794, IMO please open a new issue so we can discuss it. Personally, I think it would be fine.
