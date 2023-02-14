From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: limit build cores
Date: Tue, 14 Feb 2023 20:32:52 +0000
Message-ID: <216363.rc1106340632@nixpkgs.nixlore.dev>
In-Reply-To: <216363.patch.f3f5bfa34052@nixpkgs.nixlore.dev>
References: <216363@nixpkgs.nixlore.dev> <216363.patch.f3f5bfa34052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216363#discussion_r1106340632
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -105,6 +105,9 @@ stdenv.mkDerivation (finalAttrs: {
>      # this, maybe make cmake not look up executables in
>      # CMAKE_PREFIX_PATH.
>      cmakeFlags+=" -DCMAKE_IGNORE_PATH=${lib.getBin gettext}/bin"
> +  '' + ''
> +    # the various components of webkitgtk take a massive amount of memory to build
> +    export NIX_BUILD_CORES=$((NIX_BUILD_CORES > 12 ? 12 : NIX_BUILD_CORES))

This will unnecessarily slow down builds on powerful machines. You should probably decrease the cores nix config setting.
