From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell infrastructure doesn't include sublibs with cabal
Date: Fri, 16 Sep 2022 11:09:45 +0000
Message-ID: <191481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191481
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When trying to depend on a sublibrary of a package in `haskellPackages`, cabal reports that the component is missing although it *does* exist in the source.

### Steps To Reproduce
Steps to reproduce the behavior:
1. make a new cabal project
2. add `attoparsec:attoparsec-internal` to your build depends
3. open a new shell with `nix-shell -p cabal-install -p "haskell.packages.ghcWithPackages (ps: [ps.attoparsec])"`
4. make sure your cabal version (`cabal --version`) is above `3.4`
5. try to `cabal repl` your project
6. error:
```
Warning: No remote package servers have been specified. Usually you would have
one specified in the config file.
Resolving dependencies...
cabal: Could not resolve dependencies:
[__0] trying: bla-0.1.0.0 (user goal)
[__1] next goal: attoparsec (dependency of bla)
[__1] rejecting: attoparsec-0.14.4/installed-CgGnI4Zw7rLxLPa1up6Ms (does not
contain library 'attoparsec-internal', which is required by bla)
[__1] fail (backjumping, conflict set: attoparsec, bla)
After searching the rest of the dependency tree exhaustively, these were the
goals I've had most trouble fulfilling: bla, attoparsec
```### Expected behavior
Nix includes the sublibs just like the normal lib

### Notify maintainers

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.8, NixOS, 22.11 (Raccoon), 22.11.20220913.78bce16`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(mangoiv): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191481
