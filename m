From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Sun, 28 Mar 2021 21:55:28 +0000
Message-ID: <117881.rc602938228@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#discussion_r602938228
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/lts.nix b/pkgs/development/compilers/julia/lts.nix
> @@ -0,0 +1,148 @@
> [...]
> +    mpfr
> +    pcre2
> +  ] ++ lib.optionals stdenv.isDarwin [ CoreServices ApplicationServices ];
> +  # Julia creates symlinks in `lib/julia` by searching `LD_LIBRARY_PATH`.
> +  LD_LIBRARY_PATH = lib.makeLibraryPath buildInputs;
> +  # CMake is used to build the vendored dependencies, not Julia itself.
> +  dontUseCmakeConfigure = true;
> +  enableParallelBuilding = true;

```suggestion

```

set by cmake.
