From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: remove ncurses flag
Date: Tue, 29 Mar 2022 11:38:54 +0000
Message-ID: <164524.rc837372578@nixpkgs.nixlore.dev>
In-Reply-To: <164524.rc832693891@nixpkgs.nixlore.dev>
References: <164524@nixpkgs.nixlore.dev> <164524.rc832693891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164524#discussion_r837372578
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -282,7 +282,7 @@ in with passthru; stdenv.mkDerivation {
>  
>    CPPFLAGS = concatStringsSep " " (map (p: "-I${getDev p}/include") buildInputs);
>    LDFLAGS = concatStringsSep " " (map (p: "-L${getLib p}/lib") buildInputs);
> -  LIBS = "${optionalString (!stdenv.isDarwin) "-lcrypt"} ${optionalString (ncurses != null) "-lncurses"}";
> +  LIBS = "${optionalString (!stdenv.isDarwin) "-lcrypt"}";

Let's keep that for a separate PR.
