From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross-compiled nixos closure depends on buildPlatform nix
Date: Wed, 01 Feb 2023 18:27:01 +0000
Message-ID: <192484.c1412525835@nixpkgs.nixlore.dev>
In-Reply-To: <192484@nixpkgs.nixlore.dev>
References: <192484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192484#issuecomment-1412525835
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because the docs are only built when build == host

https://github.com/NixOS/nixpkgs/blob/652a78bf057a6d6e49ef27caa24ecee74bd533e6/pkgs/tools/package-management/nix/common.nix#L51

```
nix-repl> pkgsCross.aarch64-multiplatform.__splicedPackages.nix
«derivation /nix/store/f8i3251l24hld1x5n80x6vpvyhyfpnk2-nix-aarch64-unknown-linux-gnu-2.13.2.drv»

nix-repl> pkgsCross.aarch64-multiplatform.__splicedPackages.nix.doc
«derivation /nix/store/5laqggf6f6rlfdq7cj0cmd9l2c6d5zvv-nix-2.13.2.drv»
```


the doc output no longer depends on the out output so this is okay

```
$ nix path-info -rsSh ".#nix^doc"
/nix/store/5wvx3zil41d40dgmhvs37lclngwln6v9-nix-2.13.2-doc	 23.0M	 23.0M
```
