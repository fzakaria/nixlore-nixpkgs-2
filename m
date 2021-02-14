From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzflag: install desktop file and icon; enable parallel building
Date: Sun, 14 Feb 2021 03:56:50 +0000
Message-ID: <112719.rc575748748@nixpkgs.nixlore.dev>
In-Reply-To: <112719.rc575308005@nixpkgs.nixlore.dev>
References: <112719@nixpkgs.nixlore.dev> <112719.rc575308005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112719#discussion_r575748748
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

Can you show how this would work please?  My knowledge of autotools is limited.  I see this `bzflag.desktop` target and a related `install-desktopDATA` target in `misc/Makefile.am` and `misc/Makefile.in` respectively, but I don't see how to do `-C misc` to run them with `installTargets`.  `make misc` and `make dist` (via `installTargets`) from the top-level directory don't do the trick either (the former gives "make: Nothing to be done", the latter seems to expect a git repo).
