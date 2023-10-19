From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tkdiff: init at 5.6
Date: Thu, 19 Oct 2023 12:59:50 +0000
Message-ID: <259340.rc1365490125@nixpkgs.nixlore.dev>
In-Reply-To: <259340.patch.a7d0c0e7ca5b@nixpkgs.nixlore.dev>
References: <259340@nixpkgs.nixlore.dev> <259340.patch.a7d0c0e7ca5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259340#discussion_r1365490125
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tk/tkdiff/package.nix b/pkgs/by-name/tk/tkdiff/package.nix
> @@ -0,0 +1,43 @@
> +{ diffutils, fetchurl, lib, makeBinaryWrapper, stdenv, tk, unzip }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "tkdiff";
> +  version = "5.6";
> +
> +  src = fetchurl {

optional: if you use `fetchzip` instead, `src` will be already unpacked, so it's easier to inspect if necessary and you can avoid adding `unzip` to the inputs
