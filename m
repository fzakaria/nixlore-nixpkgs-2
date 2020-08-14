From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glibc: undefined symbol __clock_nanosleep in librt.so
Date: Fri, 14 Aug 2020 13:08:15 +0000
Message-ID: <95425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95425
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Upon trying to run haskell-language-server on current nixpkgs, hitting a `Undefined symbol __clock_nanosleep in librt.so`

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build "<nixpkgs>" -A haskell.packages.ghc883.haskell-language-server`
2. Run the binary `result/bin/haskell-language-server` on any valid haskell file, it gives some error on parsing
3. `nm -gD /nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib/librt.so | grep nano` gives a U for the symbol `__clock_nanosleep`

Current `glibc` is 2.31 while the dependency here is 2.30. Worst: there is not even a `__clock_nanosleep` symbol in the `glibc` 2.31 derivation (`nix-build "<nixpkgs> -A glibc` then `nm result/lib/librt.so | grep nano` is empty)

**Notify maintainers**

**Metadata**
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.57, NixOS, 20.09pre237781.32b46dd897a (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(theo): `"home-manager"`
 - channels(root): `"nixos-20.09pre237781.32b46dd897a"`
 - channels(arsleust): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - haskell.packages.ghc883.haskell-language-server
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95425
