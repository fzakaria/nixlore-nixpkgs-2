From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison-ucm 1.0.M1l-alpha -> 1.0.M1m-alpha
Date: Tue, 24 Nov 2020 22:46:40 +0000
Message-ID: <104809.rc529961473@nixpkgs.nixlore.dev>
In-Reply-To: <104809.rc529899415@nixpkgs.nixlore.dev>
References: <104809@nixpkgs.nixlore.dev> <104809.rc529899415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104809#discussion_r529961473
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

Sorry, I don't follow.  A quick glance at both [`make_wrapper.sh`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/make-wrapper.sh) and [docs](https://nixos.org/manual/nixpkgs/stable/#ssec-stdenv-functions) doesn't really help me understand what you mean.  Do you have an example you can point me to?
