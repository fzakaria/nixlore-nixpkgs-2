From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua/liblpeg: init at 1.0.2-1
Date: Mon, 25 Sep 2023 09:30:32 +0000
Message-ID: <257003.rc1335631019@nixpkgs.nixlore.dev>
In-Reply-To: <257003.patch.8e365d35613b@nixpkgs.nixlore.dev>
References: <257003@nixpkgs.nixlore.dev> <257003.patch.8e365d35613b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257003#discussion_r1335631019
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -428,6 +428,34 @@ with prev;
> [...]
> +    pname = "liblpeg";
> +
> +    # https://github.com/neovim/neovim/pull/25315
> +    # Original author uses gcc for darwin to compile lpeg onto `.so`.
> +    # This causes some issue with the common darwin setup to use clang, which
> +    # expects `.dylib` for `CMAKE_SHARED_LIBRARY_SUFFIX`
> +    buildPhase = ''
> +      sed -i makefile -e "s/CC = gcc/CC = clang/"

this depends on stdenv and while neovim's flake defaults to clang, it's not the case of nixpkgs thus not sure that's needed, it might be autodetected ?
