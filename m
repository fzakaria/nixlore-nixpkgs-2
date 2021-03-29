From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Mon, 29 Mar 2021 02:07:34 +0000
Message-ID: <117881.rc602975731@nixpkgs.nixlore.dev>
In-Reply-To: <117881.rc602938228@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev> <117881.rc602938228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#discussion_r602975731
X-GitHub-Login: ghost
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

See response for `stable.nix` for the same line.
