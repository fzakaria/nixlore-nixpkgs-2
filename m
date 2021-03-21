From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzflag: install desktop file and icon; enable parallel building
Date: Sun, 21 Mar 2021 05:19:00 +0000
Message-ID: <112719.rc598223137@nixpkgs.nixlore.dev>
In-Reply-To: <112719.rc575308005@nixpkgs.nixlore.dev>
References: <112719@nixpkgs.nixlore.dev> <112719.rc575308005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112719#discussion_r598223137
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/bzflag/default.nix b/pkgs/games/bzflag/default.nix
> @@ -15,6 +15,17 @@ stdenv.mkDerivation rec {
>    buildInputs = [ curl SDL2 libGLU libGL glew ncurses c-ares ]
>      ++ lib.optionals stdenv.isDarwin [ Carbon CoreServices ];
>  
> +  enableParallelBuilding = true;
> +
> +  postBuild = ''
> +    make -C misc bzflag.desktop

Yes, I got how `installTargets` works, but after reading the Makefiles, I didn't see a way to build or install it.

Anyway, after coming back to this and looking at the two desktop files again, the `data/` one is actually better, plus it's automatically installed by the Makefile -- just into the wrong place.  PR updated to use that one instead.
