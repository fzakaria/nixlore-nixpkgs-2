From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move "unstable" from version to pname
Date: Fri, 22 Jan 2021 07:37:09 +0000
Message-ID: <110442.rc562439142@nixpkgs.nixlore.dev>
In-Reply-To: <110442.patch.e19569f6a7cf@nixpkgs.nixlore.dev>
References: <110442@nixpkgs.nixlore.dev> <110442.patch.e19569f6a7cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110442#discussion_r562439142
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/frogatto/default.nix b/pkgs/games/frogatto/default.nix
> @@ -14,9 +14,10 @@ let
> [...]
>      categories = "Game;ArcadeGame;";
>    };
> -  version = "unstable-2020-12-04";
> +  pname = "frogatto-unstable";
> +  version = "2020-12-04";
>  in buildEnv {
> -  name = "frogatto-${version}";
> +  name = "${pname}-${version}"; # i don't know why this is needed

maybe it's needed because the package is build with `buildEnv`?

without it, the build fails with `name is missing`
