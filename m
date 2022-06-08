From: "ScottFreeCode" <ScottFreeCode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix shell does not provide Alex, Happy to Cabal-Install
Date: Wed, 08 Jun 2022 12:11:55 +0000
Message-ID: <176887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176887
X-GitHub-Login: ScottFreeCode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I have a Haskell package using `callCabal2nix`, with `build-tool-depends` on `alex` and `happy`. If I `nix-shell` straight into my `default.nix` and use the phase hooks, including the less commonly known `compileBuildDriverPhase`, I can build the project in a Nix shell environment. However, if I use a shell.nix that adds `cabal-install` and uses `.env` then I get an error from `cabal build` claiming it can't find/build `happy` (and the phase hooks aren't there).

Upstream issue: https://github.com/haskell/cabal/issues/7197#issuecomment-745424085

While my minimal example uses `callCabal2nix`, the same issue also affects IOG's haskell.nix (where `.shellFor` is equivalent to `.env` and is needed to `nix-shell` at all unless you want to specify individual components for `nix-shell` with `-A tmp.components.exes.tmp`): https://github.com/input-output-hk/haskell.nix/issues/798

### Steps To Reproduce

tmp.cabal:
```cabal
cabal-version:      3.0
name:               tmp
version:            0.1.0.0

author:             Demo

executable tmp
    main-is:          Main.hs

    build-depends:    base ^>=4.15.1.0
    hs-source-dirs:   app
    default-language: Haskell2010

    build-tool-depends:
          alex:alex
        , happy:happy
```
default.nix:
```nix
{ pkgs ? import <nixpkgs> {} }:
pkgs.haskellPackages.callCabal2nix "tmp" ./. {}
```
shell.nix:
```nix
{ pkgs ? import <nixpkgs> {} }:
(pkgs.haskell.lib.addBuildTool
  (import ./. { inherit pkgs; })
  pkgs.cabal-install
).env
```
How to get the error:

1. `nix-shell`
2. `cabal build`

#### output

> Warning: No remote package servers have been specified. Usually you would have
one specified in the config file.
Resolving dependencies...
cabal: Could not resolve dependencies:
[__0] trying: tmp-0.1.0.0 (user goal)
[__1] unknown package: tmp:happy:exe.happy (dependency of tmp)
[__1] fail (backjumping, conflict set: tmp, tmp:happy:exe.happy)
After searching the rest of the dependency tree exhaustively, these were the
goals I've had most trouble fulfilling: tmp, tmp:happy:exe.happy

### Expected behavior

Cabal builds the project locally.

### Screenshots

N/A

### Additional context

If you do the following, you bypass the issue:

app/Main.hs:
```haskell
main = print "Hello world"
```
1. `nix-shell default.nix` (i.e. don't use .env)
2. `eval "$compileBuildDriverPhase"`
3. `eval "$configurePhase"`
4. `eval "$buildPhase"`

Program is built to: dist/build/tmp/tmp

The way that nix-build does it (and which avoiding .env allows you to do by explicitly evaling the hooks) uses Setup.hs instead of the cabal executable. The default Setup.hs it uses appears to be:
```haskell
import Distribution.Simple
main = defaultMain
```
It looks like it prefers a local Setup.hs, even though I don't have custom build type set, so that's… interesting and potentially an incorrectly handled edge case?

### Notify maintainers

@cdepillabout

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.05 (Quokka), 22.05.481.40e2b1ae053`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - channels(scott): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176887
