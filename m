From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Sun, 08 Oct 2023 14:18:52 +0000
Message-ID: <257780.rc1349704297@nixpkgs.nixlore.dev>
In-Reply-To: <257780.rc1345827740@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.rc1345827740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1349704297
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/derivation.nix b/pkgs/applications/misc/blender/derivation.nix
> @@ -0,0 +1,268 @@
> [...]
> +, openpgl
> +, mesa
> +, runCommand
> +, version, hashes, isLTS
> +}:
> +
> +let
> +  python = python310Packages.python;

The same way you would test `python3.withPackages`, the only difference is that the blender derivation hints about which python version it's based and pass the package scope to the function you pass to withPackages. That's the reason it exists.

And to open a python REPL inside blender you run it with `blender --background --python-console`. You can also pass a script with `blender --python script.py` to check for the imports.
