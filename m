From: "willjr" <willjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add KACST TrueType Arabic fonts
Date: Tue, 05 Apr 2022 00:53:41 +0000
Message-ID: <166166.rc842248228@nixpkgs.nixlore.dev>
In-Reply-To: <166166.patch.37f9102a1deb@nixpkgs.nixlore.dev>
References: <166166@nixpkgs.nixlore.dev> <166166.patch.37f9102a1deb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166166#discussion_r842248228
X-GitHub-Login: willjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/kacst/default.nix b/pkgs/data/fonts/kacst/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, fetchurl, lib }:
> +
> +stdenv.mkDerivation {
> +  pname = "kacst";
> +  version = "2.01";
> +
> +  src = fetchurl {
> +    url = "mirror://debian/pool/main/f/fonts-kacst/fonts-kacst_2.01+mry.orig.tar.bz2";

(suggestion, non-blocking)

A common convention is to replace version tokens with the `${version}` variable.

```suggestion
    url = "mirror://debian/pool/main/f/fonts-kacst/fonts-kacst_${version}+mry.orig.tar.bz2";
```
