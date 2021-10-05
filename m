From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bigloo: explicitly depend on unistring on darwin
Date: Tue, 05 Oct 2021 09:14:23 +0000
Message-ID: <140521.rc722046551@nixpkgs.nixlore.dev>
In-Reply-To: <140521.patch.5e8df93155f1@nixpkgs.nixlore.dev>
References: <140521@nixpkgs.nixlore.dev> <140521.patch.5e8df93155f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140521#discussion_r722046551
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bigloo/default.nix b/pkgs/development/compilers/bigloo/default.nix
> @@ -13,9 +13,10 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ autoconf automake libtool ];
>  
> -  buildInputs = lib.optional stdenv.isDarwin
> +  buildInputs = lib.optionals stdenv.isDarwin [
>      darwin.apple_sdk.frameworks.ApplicationServices

darwin should not be used as an input
