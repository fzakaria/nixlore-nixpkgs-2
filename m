From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luarocks-nix: bump
Date: Wed, 30 Mar 2022 09:55:17 +0000
Message-ID: <166162.rc838353657@nixpkgs.nixlore.dev>
In-Reply-To: <166162.rc837866083@nixpkgs.nixlore.dev>
References: <166162@nixpkgs.nixlore.dev> <166162.rc837866083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166162#discussion_r838353657
X-GitHub-Login: teto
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

I've tested this PR without your commit and I could run `make functionaltest` (though some tests fail but it has always been the case). Could you check it was the case for you ? and if yes revert the changes that broke it. I use make functionaltest locally to develop on neovim. Tests are too flaky to enable it for everyone but it's important to keep the ability to run them.
