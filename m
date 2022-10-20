From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] minetestWithPackages,minetestPackages: init (minetest bundled with mods and games, package set generated from ContentDB)
Date: Thu, 20 Oct 2022 11:34:00 +0000
Message-ID: <194749.c1285373430@nixpkgs.nixlore.dev>
In-Reply-To: <194749@nixpkgs.nixlore.dev>
References: <194749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194749#issuecomment-1285373430
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's already so bloated we should just keep adding more? Keeping a generated 1MB file out of the repo seems like a very easy win with basically no downside, it's not like adding another input is a hassle.

Adding a new input **and keeping it updated** _is_ a hassle without the still experimental flakes.
And having a package in nixpkgs has a ton of other advantages, such as discoverability, inclusion in repology, and archival of sources in software heritage.

> Sound like a perfect example of something that can live in it's own repo.

Why? As mentioned in https://github.com/NixOS/nixpkgs/pull/194749#issuecomment-1272266538 we have a consensus about including generated sets in nixpkgs. What is different about this set from haskell, emacs, vim, node, r... packages?

> People with bad internet would likely disagree.

Trust me, I know how bad modern software can get with a bad internet connection! I had a terrible one until not so long ago. That's why I tried to optimize this as much as possible (it's now down to <1 MB uncompressed, 180K gzipped). In nixpkgs there are multiple packages that are _individually_ more than that size.

There is still something I can do, though I'm not sure if that would be accepted: instead of only having a `.nix` file as mentioned in https://github.com/NixOS/nixpkgs/pull/194749#issuecomment-1271651430, there could be just a 600K (150K gzipped) `.json` file. Then the nix code would just be something like
```nix
map mkMinetestPackage (importJSON ./packages.json)
```
