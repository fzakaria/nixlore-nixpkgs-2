From: "d12frosted" <d12frosted@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linker failures when building Haskell libraries on macos
Date: Mon, 07 Jun 2021 05:53:45 +0000
Message-ID: <126042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126042
X-GitHub-Login: d12frosted
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Whenever I use `nix-build` to build Haskell project with a library I get the following linker failures:
```
impure path `/private/tmp/nix-build-haskell-nix-test-0.1.0.0.drv-0/ghc38817_0/ghc_8.filelist' used in link

<no location info>: error:
    `ld' failed in phase `Merge objects'. (Exit code: 1)
```
[Full build.log](https://github.com/NixOS/nixpkgs/files/6606175/build.log)

**To Reproduce**
Steps to reproduce the behavior:
1. clone https://github.com/d12frosted/haskell-nix-test
2. `nix-build release.nix`

**Expected behavior**
Everything builds fine.

**Additional context**

Labels: macos, haskell

I noticed that everything is fine when I build an application produced by `cabal init`, e.g. there is no library. And it works on Ubuntu and Arch Linux. I have this problem on a fresh macos install (untouched by brew).

**Notify maintainers**

**Metadata**
```
$ nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.03 MiB unpacked):
  /nix/store/8lhb79fg4n70ixlll090wqlnzd2ahbd8-nix-info
  /nix/store/s9r8s3zidsjgsb63l05453g0wsjgqn89-DarwinTools-1
copying path '/nix/store/s9r8s3zidsjgsb63l05453g0wsjgqn89-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/8lhb79fg4n70ixlll090wqlnzd2ahbd8-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.5.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(d12frosted): `"unstable-21.11pre294098.4df31757808"`
 - channels(root): `"nixpkgs-21.11pre293858.141b2b111d7"`
 - nixpkgs: `/Users/d12frosted/.nix-defexpr/channels_root/nixpkgs`
```
**Invalid OS version detected**. Output says that I am on macOS 10.16, but in reality I am on 11.4.

https://user-images.githubusercontent.com/6507913/120965965-35ed3480-c76e-11eb-85b4-1d1a8b130a5c.png

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126042
