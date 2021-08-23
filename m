From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cargo-embed: fix darwin build
Date: Mon, 23 Aug 2021 14:17:00 +0000
Message-ID: <135445.rc694013736@nixpkgs.nixlore.dev>
In-Reply-To: <135445.rc693945701@nixpkgs.nixlore.dev>
References: <135445@nixpkgs.nixlore.dev> <135445.rc693945701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135445#discussion_r694013736
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-embed/default.nix b/pkgs/development/tools/rust/cargo-embed/default.nix
> @@ -16,7 +23,7 @@ rustPlatform.buildRustPackage rec {
>    cargoSha256 = "00p2rwqrax99kwadc8bfq8pbcijals2nzpx43wb03kwxl4955wn9";
>  
>    nativeBuildInputs = [ pkg-config rustfmt ];
> -  buildInputs = [ libusb1 libftdi1 ];
> +  buildInputs = [ libusb1 libftdi1 ] ++ lib.optionals stdenv.isDarwin [ AppKit ];

Doesn't matter really what is used. Either is fine.
