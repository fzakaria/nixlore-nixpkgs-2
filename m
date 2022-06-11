From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gforth: explicitly set lispdir
Date: Sat, 11 Jun 2022 18:10:10 +0000
Message-ID: <175200.rc895052763@nixpkgs.nixlore.dev>
In-Reply-To: <175200.rc895047155@nixpkgs.nixlore.dev>
References: <175200@nixpkgs.nixlore.dev> <175200.rc895047155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175200#discussion_r895052763
X-GitHub-Login: risicle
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

:eyes: That's a good point. May as well fix while I'm here.
