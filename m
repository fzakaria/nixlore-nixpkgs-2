From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison-ucm 1.0.M1l-alpha -> 1.0.M1m-alpha
Date: Fri, 27 Nov 2020 05:00:45 +0000
Message-ID: <104809.rc531383345@nixpkgs.nixlore.dev>
In-Reply-To: <104809.rc529899415@nixpkgs.nixlore.dev>
References: <104809@nixpkgs.nixlore.dev> <104809.rc529899415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104809#discussion_r531383345
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/unison/default.nix b/pkgs/development/compilers/unison/default.nix
> @@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
>    dontConfigure = true;
>  
>    nativeBuildInputs = stdenv.lib.optional (!stdenv.isDarwin) autoPatchelfHook;
> -  buildInputs = stdenv.lib.optionals (!stdenv.isDarwin) [ ncurses5 zlib gmp ];
> +  buildInputs = [ less ] ++ (stdenv.lib.optionals (!stdenv.isDarwin) [ ncurses5 zlib gmp ]);

Ah great, thanks!  Updated and tested that it works correctly in a pure shell.
