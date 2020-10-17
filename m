From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nix eval` cannot evaluate any package
Date: Sat, 17 Oct 2020 18:59:10 +0000
Message-ID: <100863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100863
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Per the title, trying to `nix eval` any package from a Nixpkgs checkout errors out because fetchurlBoot doesn't support the `hash` argument. Adding `hash` alongside `sha256` in `pkgs/build-support/fetchurl/boot.nix` then complains about `postFetch`, and adding an ellipsis complains about missing `overrideAttrs`.

https://logs.nix.samueldr.com/nixos/2020-10-17#1602958244-1602958423

**To Reproduce**
Steps to reproduce the behavior:
1. `nix eval .#hello` from within a Nixpkgs checkout
2. See the following:

```
trace: `mkStrict' is obsolete; use `mkOverride 0' instead.
trace: Warning: `showVal` is deprecated and will be removed in the next release, please use `traceSeqN`
trace: `lib.nixpkgsVersion` is deprecated, use `lib.version` instead!
trace: lib.zip is deprecated, use lib.zipAttrsWith instead
trace: warning: lib.readPathsFromFile is deprecated, use a list instead
error: --- TypeError ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
at: (26:6) in file: /nix/store/3zknvlb748m6jngn3qbxwgan211hi6q6-source/pkgs/development/interpreters/python/fetchpypi.nix

    25|     url = computeUrl (builtins.removeAttrs attrs ["sha256" "hash"]) ;
    26|   in fetchurl {
      |      ^
    27|     inherit url sha256 hash;

anonymous function at /nix/store/3zknvlb748m6jngn3qbxwgan211hi6q6-source/pkgs/build-support/fetchurl/boot.nix:5:1 called with unexpected argument 'hash'
(use '--show-trace' to show detailed location information)
```

3. Cry

**Expected behavior**
Don't error out.

**Additional context**
I can't debug further, because adding `--show-trace` just hangs.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.13-zen1, NixOS, 21.03.20201014.ecc99cd-cosmere (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 3.0pre20201008_58dadf2`
 - channels(vin): `""`
 - channels(root): `""`
 - nixpkgs: `/home/vin/.config/nixpkgs/compat`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100863
