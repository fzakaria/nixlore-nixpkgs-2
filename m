From: "peacememories" <peacememories@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: avr-gcc crashes because of -iframework option on macos
Date: Wed, 09 Aug 2023 21:29:23 +0000
Message-ID: <248206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248206
X-GitHub-Login: peacememories
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am trying to set up an AVR build toolchain. After reading [this comment](https://discourse.nixos.org/t/struggling-to-install-avr-gcc/8755/4) I tried to create a shell using
```
nix-shell -p pkgs.pkgsCross.avr.buildPackages.gcc
```
but the resulting `avr-gcc` command fails with
```
[nix-shell:~]$ avr-gcc
avr-gcc: error: unrecognized command-line option ‘-iframework’
avr-gcc: error: unrecognized command-line option ‘-iframework’
avr-gcc: error: unrecognized command-line option ‘-iframework’
avr-gcc: error: unrecognized command-line option ‘-iframework’
avr-gcc: error: unrecognized command-line option ‘-iframework’
avr-gcc: error: unrecognized command-line option ‘-iframework’
avr-gcc: error: unrecognized command-line option ‘-iframework’
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install nix with nixpkgs channel `23.05-darwin` or `unstable`
2. Create a shell containing `pkgs.pkgsCross.avr.buildPackages.gcc`
3. Try to run `avr-gcc`

### Expected behavior
The command should still crash, but with "no input files" as an error.
The raw command `avr-gcc-12.2.0` does this, but trying to build with this results in an error similar to https://github.com/NixOS/nixpkgs/issues/48205, which I assume would be fixed by the wrapper (since the solution in the issue was also to add a wrapper).

### Additional context

I found some similar issues by doing a [Github search](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20iframework&type=code)

It seems that this is a common problem with a Darwin shim interfering with cross compiler toolchains that don't need the shim since they don't use the host gcc? I found [this solution](https://github.com/NixOS/nixpkgs/blob/fa1d4611cc2ce41d7b93c4a8e8db0efaaf286475/pkgs/development/tools/simavr/setup-hook-darwin.sh#L3-L6) in the derivation for `simavr`

### Notify maintainers

@Synthetica9 @vcunat @Ericson2314

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.4.0, macOS 13.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixpkgs-23.05-darwin"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248206
