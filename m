From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] SDL_compat: init at 1.2.52
Date: Thu, 19 May 2022 12:59:02 +0000
Message-ID: <172299.rc877024039@nixpkgs.nixlore.dev>
In-Reply-To: <172299.patch.6bfcd51c8a1d@nixpkgs.nixlore.dev>
References: <172299@nixpkgs.nixlore.dev> <172299.patch.6bfcd51c8a1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172299#discussion_r877024039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rott/default.nix b/pkgs/games/rott/default.nix
> @@ -1,5 +1,26 @@
> [...]
> +}:
>  
> +let
> +  # Allow the game to be launched from a user's PATH and load the game data from the user's home directory.
> +  launcher = writeShellScript "rott" ''
> +    set -eEuo pipefail
> +    dir=$HOME/.rott/data
> +    test -e $dir || mkdir -p $dir

```suggestion
mkdir -p $dir
```
``mkdir -p`` shouldn't fail if the directory exists and noop.
