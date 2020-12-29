From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdr-plus: init at 2020-10-29
Date: Tue, 29 Dec 2020 00:13:59 +0000
Message-ID: <102922.rc549524798@nixpkgs.nixlore.dev>
In-Reply-To: <102922.rc531478735@nixpkgs.nixlore.dev>
References: <102922@nixpkgs.nixlore.dev> <102922.rc531478735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102922#discussion_r549524798
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/hdr-plus/default.nix b/pkgs/applications/graphics/hdr-plus/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, fetchFromGitHub
> +, cmake, halide
> +, libpng, libjpeg, libtiff, libraw
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "hdr-plus-unstable";
> +  version = "2020-10-29";

We actually do both and there's a growing number of packages doing it this way. Without an RFC or something to further clarify this, I now agree with the reading of the guidelines that places it in pname, especially since it is also stated that `version` **must** start with a number.

That said, the commit title prolly shouldn't include the "-unstable" bit in the pkg-name, judging by how other package commits handle it. I'll fix the title & force push, without touching this though.
