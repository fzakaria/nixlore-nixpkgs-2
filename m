From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-raze: fix darwin
Date: Sat, 29 May 2021 01:12:42 +0000
Message-ID: <124343.rc641869188@nixpkgs.nixlore.dev>
In-Reply-To: <124343.rc640264270@nixpkgs.nixlore.dev>
References: <124343@nixpkgs.nixlore.dev> <124343.rc640264270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124343#discussion_r641869188
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-raze/default.nix b/pkgs/development/tools/rust/cargo-raze/default.nix
> @@ -19,7 +19,7 @@ rustPlatform.buildRustPackage rec {
>    buildInputs = [ curl libgit2 openssl ]
>      ++ lib.optional stdenv.isDarwin Security;
>  
> -  doCheck = true;
> +  doCheck = ! stdenv.isDarwin;

But the variation between runs is high anyway. I can't reproduce any socket related issues locally, but I suspect it might be because I'm not running with the same sandbox settings as hydra.
