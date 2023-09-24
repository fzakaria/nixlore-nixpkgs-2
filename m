From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua/liblpeg: init at 1.0.2-1
Date: Sun, 24 Sep 2023 21:26:12 +0000
Message-ID: <257003.rc1335247726@nixpkgs.nixlore.dev>
In-Reply-To: <257003.patch.8e365d35613b@nixpkgs.nixlore.dev>
References: <257003@nixpkgs.nixlore.dev> <257003.patch.8e365d35613b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257003#discussion_r1335247726
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -428,6 +429,34 @@ with prev;
> [...]
> +    # https://github.com/neovim/neovim/pull/25315
> +    # Original author uses gcc for darwin to compile lpeg onto `.so`.
> +    # This causes some issue with the common darwin setup to use clang, which
> +    # expects `.dylib` for `CMAKE_SHARED_LIBRARY_SUFFIX`
> +    buildPhase = ''
> +      sed -i makefile -e "s/CC = gcc/CC = clang/"
> +      sed -i makefile -e "s/-bundle/-dynamiclib/"
> +      make macosx

It should probably also be patched to provide dynamic libraries for Linux.
