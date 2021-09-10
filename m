From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] souffle: 2.0.2 -> 2.1
Date: Fri, 10 Sep 2021 13:52:41 +0000
Message-ID: <135688.rc706200434@nixpkgs.nixlore.dev>
In-Reply-To: <135688.rc696149215@nixpkgs.nixlore.dev>
References: <135688@nixpkgs.nixlore.dev> <135688.rc696149215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135688#discussion_r706200434
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/souffle/default.nix b/pkgs/development/compilers/souffle/default.nix
> @@ -10,31 +10,30 @@ let
> [...]
>      rev    = version;
> -    sha256 = "1fa6yssgndrln8qbbw2j7j199glxp63irfrz1c2y424rq82mm2r5";
> +    sha256 = "11x3v78kciz8j8p1j0fppzcyl2lbm6ib4svj6a9cwi836p9h3fma";
>    };
>  
> -  nativeBuildInputs = [ autoreconfHook bison flex mcpp doxygen graphviz makeWrapper perl ];
> -  buildInputs = [ ncurses zlib sqlite libffi ];
> +  nativeBuildInputs = [ bison cmake flex lsb-release git mcpp doxygen graphviz makeWrapper perl ];

I tried to work around these dependencies, but with the changes I made the build no longer works, nor does it output any useful error messages:
```
these derivations will be built:
  /nix/store/l448hi41b2nwbs302fy3j1kd9gg7ir3b-souffle-2.1.drv
building '/nix/store/l448hi41b2nwbs302fy3j1kd9gg7ir3b-souffle-2.1.drv'...
builder for '/nix/store/l448hi41b2nwbs302fy3j1kd9gg7ir3b-souffle-2.1.drv' failed with exit code 1
error: build of '/nix/store/l448hi41b2nwbs302fy3j1kd9gg7ir3b-souffle-2.1.drv' failed
```
