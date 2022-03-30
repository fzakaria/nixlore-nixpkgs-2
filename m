From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luarocks-nix: bump
Date: Wed, 30 Mar 2022 10:52:45 +0000
Message-ID: <166162.rc838403761@nixpkgs.nixlore.dev>
In-Reply-To: <166162.rc837866083@nixpkgs.nixlore.dev>
References: <166162@nixpkgs.nixlore.dev> <166162.rc837866083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166162#discussion_r838403761
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -97,12 +93,12 @@ in
> [...]
> -      "-DLIBLUV_LIBRARY=${luvpath}"
> +      # Don't use downloaded dependencies. At the end of the configurePhase one
> +      # can spot that cmake says this option was "not used by the project".
> +      # That's because all dependencies were found and
> +      # third-party/CMakeLists.txt is not read at all.
>        "-DUSE_BUNDLED=OFF"
>      ]
> -    ++ optional doCheck "-DBUSTED_PRG=${neovimLuaEnv}/bin/busted"

Tests fail for me even on branch master :/
