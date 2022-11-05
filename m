From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad.base: expose binaries on darwin
Date: Sat, 05 Nov 2022 19:55:52 +0000
Message-ID: <199733.rc1014715353@nixpkgs.nixlore.dev>
In-Reply-To: <199733@nixpkgs.nixlore.dev>
References: <199733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199733#discussion_r1014715353
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -165,6 +173,14 @@ stdenv.mkDerivation rec {
>    ++ optional (debug) valgrind
>    ;
>  
> +  postInstall = optionalString stdenv.isDarwin ''

i would do the `cp` and the `makeWrapper` in the main package
which wraps and selectively passes through the built products from `kicad.base`

the stuff in base.nix is intended to be just the building
with the stuff in default.nix being the packaging to make it usable
