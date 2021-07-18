From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell: cabal unable to find alex and happy in a shell produced with `shellFor`
Date: Sun, 18 Jul 2021 14:50:26 +0000
Message-ID: <130556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130556
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I have `alex` and `happy` listed in the `build-tool-depends` section of my cabal file ([here](https://github.com/ethereum/act/blob/master/src/act.cabal#L39)), but when I enter a nix shell created with `haskellPackages.shellFor` cabal is unable to find these dependencies and gives the following error:

```
Warning: The package list for 'hackage.haskell.org' does not exist. Run 'cabal
update' to download it.RemoteRepo {remoteRepoName = RepoName
"hackage.haskell.org", remoteRepoURI = http://hackage.haskell.org/,
remoteRepoSecure = Just True, remoteRepoRootKeys =
["fe331502606802feac15e514d9b9ea83fee8b6ffef71335479a2e68d84adc6b0","1ea9ba32c526d1cc91ab5e5bd364ec5e9e8cb67179a471872f6e26f0ae773d42","2c6c3627bd6c982990239487f1abd02e08a02e6cf16edb105a8012d444d870c3","0a5c7ea47cd1b15f01f5f51a33adda7e655bc0f0b0615baa8e271f4c3351e21d","51f0161b906011b52c6613376b1ae937670da69322113a246a09f807c62f6921"],
remoteRepoKeyThreshold = 3, remoteRepoShouldTryHttps = True}
Resolving dependencies...
cabal: Could not resolve dependencies:
[__0] trying: act-0.1.0.0 (user goal)
[__1] unknown package: act:happy:exe.happy (dependency of act)
[__1] fail (backjumping, conflict set: act, act:happy:exe.happy)
After searching the rest of the dependency tree exhaustively, these were the
goals I've had most trouble fulfilling: act, act:happy:exe.happy
```

Both `alex` and `happy` are available on path in the shell:

```
> which alex
/nix/store/kw7250df32diiis9wx0x78irinnzibim-alex-3.2.6/bin/alex
> which happy
/nix/store/3k6bs1nz6bpkj9pfsfpmyqpfy0kjw5bd-happy-1.20.0/bin/happy
```

I can work around this by running `cabal v2-update` and then cabal will download and build `alex` and `happy` by itself, but I would prefer to avoid any impurities here and have cabal pull all it's dependencies from the nix-shell.

note that `haskell.nix` suffers from the same issue: https://github.com/input-output-hk/haskell.nix/issues/839

cc @Ericson2314 @peti @ElvishJerricco

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130556
