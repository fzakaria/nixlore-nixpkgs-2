From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-update: fix darwin build
Date: Sun, 16 Aug 2020 14:17:15 +0000
Message-ID: <95581.rc471118238@nixpkgs.nixlore.dev>
In-Reply-To: <95581.rc471117651@nixpkgs.nixlore.dev>
References: <95581@nixpkgs.nixlore.dev> <95581.rc471117651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95581#discussion_r471118238
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/cargo-update/default.nix b/pkgs/tools/package-management/cargo-update/default.nix
> @@ -25,7 +27,7 @@ rustPlatform.buildRustPackage rec {
>  
>    nativeBuildInputs = [ cmake pkg-config ];
>    buildInputs = [ libgit2 libssh2 openssl zlib ]
> -    ++ stdenv.lib.optional stdenv.isDarwin curl;
> +    ++ stdenv.lib.optional stdenv.isDarwin [ curl Security ];

Fixed.
