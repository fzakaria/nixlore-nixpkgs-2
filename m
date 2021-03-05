From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrangler: build against system OpenSSL
Date: Fri, 05 Mar 2021 06:54:13 +0000
Message-ID: <115057.rc588070652@nixpkgs.nixlore.dev>
In-Reply-To: <115057.rc587760625@nixpkgs.nixlore.dev>
References: <115057@nixpkgs.nixlore.dev> <115057.rc587760625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115057#discussion_r588070652
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wrangler/default.nix b/pkgs/development/tools/wrangler/default.nix
> @@ -13,16 +13,18 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoSha256 = "0w845virvw7mvibc76ar2hbffhfzj2v8v1xkrsssrgzyaryb48jk";
>  
> -  nativeBuildInputs = [ perl ] ++ lib.optionals stdenv.isLinux [ pkg-config ];
> +  nativeBuildInputs = [ pkg-config ];
>  
> -  buildInputs = lib.optionals stdenv.isLinux [ openssl ]
> +  buildInputs = [ openssl ]

> Do you mean on the Mac? I don't know for sure, I don't have a Mac.

Oops, for some reason I thought you did. My bad.

Just checked and it was using the vendored `openssl` on darwin.
