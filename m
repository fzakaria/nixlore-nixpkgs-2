From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gforth: explicitly set lispdir
Date: Sat, 11 Jun 2022 17:07:11 +0000
Message-ID: <175200.rc895047155@nixpkgs.nixlore.dev>
In-Reply-To: <175200.patch.27d4500b6184@nixpkgs.nixlore.dev>
References: <175200@nixpkgs.nixlore.dev> <175200.patch.27d4500b6184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175200#discussion_r895047155
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gforth/default.nix b/pkgs/development/compilers/gforth/default.nix
> @@ -26,15 +27,17 @@ in stdenv.mkDerivation rec {
>  
>    passthru = { inherit bootForth; };
>  
> -  configureFlags = lib.optional stdenv.isDarwin [ "--build=x86_64-apple-darwin" ];
> +  configureFlags = [
> +    "--with-lispdir=${lispDir}"
> +  ] ++ lib.optionals stdenv.isDarwin [

&& stdenv.isx86_64?
