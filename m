From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cargo-embed: fix darwin build
Date: Mon, 23 Aug 2021 13:10:29 +0000
Message-ID: <135445.rc693956839@nixpkgs.nixlore.dev>
In-Reply-To: <135445.rc693945701@nixpkgs.nixlore.dev>
References: <135445@nixpkgs.nixlore.dev> <135445.rc693945701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135445#discussion_r693956839
X-GitHub-Login: happysalada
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

I do like the optionals better of the optional for the simple reason that I find it more extensible. If I anything needs to be added, then it's a smaller change.
If you don't feel strongly about it, I would like to keep it.
