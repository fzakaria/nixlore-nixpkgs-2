From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] minetestWithPackages,minetestPackages: init (minetest bundled with mods and games, package set generated from ContentDB)
Date: Fri, 07 Oct 2022 14:12:26 +0000
Message-ID: <194749.c1271651430@nixpkgs.nixlore.dev>
In-Reply-To: <194749@nixpkgs.nixlore.dev>
References: <194749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194749#issuecomment-1271651430
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The generated file is 1MB! Honestly think this would be better in an external repo.

Well, it's not like this is the first or the biggest generated file in nixpkgs:

```
$ du -h pkgs/development/haskell-modules/hackage-packages.nix
12M     pkgs/development/haskell-modules/hackage-packages.nix
$ find . -type f -name '*.lock' -exec du -ch {} + | grep total$
11M     total
```

And it compresses well. Then, after this first commit, it's just going to be small diffs.

Still, I _could_ take some steps to further minimize file size:

* Sort the packages before writing them out. This hopefully makes compression of multiple update commits even easier, other than improving diffs.
* Do not commit the cache file, keep it somewhere else. But...
  * Other package sets _do_ have their caches committed. For example we have `.yaml`s for `haskellPackages`.
  * It's nice to be able to regenerate the `.nix` file just from data present in nixpkgs (that's why I added the `-offline` option)
* Do not have a separate cache file at all, rederive everything from the `.nix` file.
  * Can be done with some `eval` shenanigans:
    ```
    nix eval --impure --json --expr 'import pkgs/games/minetest/packages/contentdb/default.nix { lib = (import ./. {}).lib; fetchurl = x: x; buildMinetestPackage = x: x; }'
    ```
    ...but that seems a little too complex

I will do the first point, that just makes sense.
I'd rather not touch the cache, but I'll do the second or preferably third point if necessary.
