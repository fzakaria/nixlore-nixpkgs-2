From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell-updates: package.cache.lock file "hLock: invalid argument" error with ghc8104 in WSL1
Date: Tue, 20 Jul 2021 08:37:51 +0000
Message-ID: <130731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130731
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Building ghc with hledger breaks saying
>ghc-pkg: Couldn't open database /nix/store/yl86ak31g3q3lg75kj0ackhg4aylklbh-ghc-8.10.4-with-packages/lib/ghc-8.10.4/package.conf.d for modification: {handle: /nix/store/yl86ak31g3q3lg75kj0ackhg4aylklbh-ghc-8.10.4-with-packages/lib/ghc-8.10.4/package.conf.d/package.cache.lock}: hLock: invalid argument (Invalid argument)
builder for '/nix/store/53wiwa4xwpy0m7mwrpkppvnaf7ddbva5-ghc-8.10.4-with-packages.drv' failed with exit code 1
error: build of '/nix/store/53wiwa4xwpy0m7mwrpkppvnaf7ddbva5-ghc-8.10.4-with-packages.drv' failed

**To Reproduce**
Steps to reproduce the behavior:
Run `NIX_PATH=nixpkgs=http://nixos.org/channels/nixpkgs-unstable/nixexprs.tar.xz nix-build -E '(with import <nixpkgs> {}; pkgs.haskell.packages.ghc8104.ghcWithPackages (pkgs: [pkgs.hledger]))'`

**Expected behavior**
`/nix/store/53wiwa4xwpy0m7mwrpkppvnaf7ddbva5-ghc-8.10.4-with-packages.drv` should be built.

**Additional context**
Using ghc884 `NIX_PATH=nixpkgs=http://nixos.org/channels/nixpkgs-unstable/nixexprs.tar.xz nix-build -E '(with import <nixpkgs> {}; pkgs.haskell.packages.ghc884.ghcWithPackages (pkgs: [pkgs.hledger]))'` build just fine.

Tried to build that on nixos-shell due to potential WSL interference using remote builder technique but that throws OOM.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.0-19041-Microsoft, Arch Linux, noversion`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(dkahlenberg): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/fa0lfgl92zy6cgjb20v95x15laxjd1qy-nixexprs.tar.xz`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130731
