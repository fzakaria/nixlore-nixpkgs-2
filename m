From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cargo-embed: fix darwin build
Date: Mon, 23 Aug 2021 12:55:40 +0000
Message-ID: <135445.rc693945701@nixpkgs.nixlore.dev>
In-Reply-To: <135445.patch.62280d337296@nixpkgs.nixlore.dev>
References: <135445@nixpkgs.nixlore.dev> <135445.patch.62280d337296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135445#discussion_r693945701
X-GitHub-Login: figsoda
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

```suggestion
  buildInputs = [ libusb1 libftdi1 ] ++ lib.optional stdenv.isDarwin AppKit;
```
