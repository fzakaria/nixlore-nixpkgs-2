From: "N0lim" <N0lim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stack do not create new project
Date: Sat, 28 Aug 2021 15:06:22 +0000
Message-ID: <136036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136036
X-GitHub-Login: N0lim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i tried to create new project
```console
[n0lim@nixos-PC:~/HaskellProjects/VirusWar]$ stack init
Writing implicit global project config file to: /home/n0lim/.stack/global-project/stack.yaml
Note: You can change the snapshot via the resolver field there.
Using latest snapshot resolver: lts-18.7
error: attribute 'ghc8106' missing, at (string):1:43
(use '--show-trace' to show detailed location information)
```
```console
[n0lim@nixos-PC:~/HaskellProjects]$ stack --version
2.7.1 x86_64 hpack-0.34.4
```
```console
[n0lim@nixos-PC:~/HaskellProjects]$ ghc --version
The Glorious Glasgow Haskell Compilation System, version 8.10.4
```
I tried to find the right version of ghc and did not find it
```console
[n0lim@nixos-PC:~/HaskellProjects/VirusWar]$ nix-env -qaPA 'nixos.haskell.compiler'
nixos.haskell.compiler.ghc8102Binary           ghc-8.10.2-binary
nixos.haskell.compiler.ghc8102BinaryMinimal    ghc-8.10.2-binary
nixos.haskell.compiler.ghc8104                 ghc-8.10.4
nixos.haskell.compiler.integer-simple.ghc8104  ghc-8.10.4
nixos.haskell.compiler.ghc865Binary            ghc-8.6.5-binary
nixos.haskell.compiler.ghc884                  ghc-8.8.4
nixos.haskell.compiler.integer-simple.ghc884   ghc-8.8.4
nixos.haskell.compiler.ghc901                  ghc-9.0.1
nixos.haskell.compiler.integer-simple.ghc901   ghc-9.0.1
nixos.haskell.compiler.ghcHEAD                 ghc-9.3.20210504
nixos.haskell.compiler.native-bignum.ghcHEAD   ghc-9.3.20210504
```
I installed higher version of package then needed
``` console
[n0lim@nixos-PC:~/HaskellProjects]$ nix-env -iA nixos.haskell.compiler.ghc901
installing 'ghc-9.0.1'
these paths will be fetched (140.38 MiB download, 1848.59 MiB unpacked):
  /nix/store/as2yi76lwc4bxyhhrsd0j3516zvy3131-ghc-9.0.1
  /nix/store/rvaq1ap00lvnznkml7v25m9l3wr4nfww-ghc-9.0.1-doc
copying path '/nix/store/rvaq1ap00lvnznkml7v25m9l3wr4nfww-ghc-9.0.1-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/as2yi76lwc4bxyhhrsd0j3516zvy3131-ghc-9.0.1' from 'https://cache.nixos.org'...
building '/nix/store/j33x53l84f7i705b4c6yrldwv5fwy26g-user-environment.drv'...
created 3 symlinks in user environment
```
```console
[n0lim@nixos-PC:~/HaskellProjects/VirusWar]$ ghc --version
The Glorious Glasgow Haskell Compilation System, version 9.0.1
```
And this did not help me
```console
[n0lim@nixos-PC:~/HaskellProjects/VirusWar]$ stack init
error: attribute 'ghc8106' missing, at (string):1:43
(use '--show-trace' to show detailed location information)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136036
