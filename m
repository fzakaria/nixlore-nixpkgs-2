From: "dwf" <dwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodejs doesn't cross-compile to non-executable hostPlatform
Date: Sat, 23 Oct 2021 11:22:50 +0000
Message-ID: <142651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142651
X-GitHub-Login: dwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Cross-compiling nodejs for a hostPlatform whose binaries can't be executed on the buildPlatform fails.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build '<nixpkgs>' -A pkgsCross.raspberryPi.nodejs_latest`

Also fails with `nodejs-slim`, `nodejs-12_x`, `nodejs-14_x`, etc.

### Expected behavior
The package to be built successfully.

### Additional context

The problem seems to be that binaries, notably `out/Release/bytecode_builtins_list_generator`, need to be built with the build environment toolchain, not the host toolchain. Node's build process allows specification of the location of the necessary build compilers via environment variables (`AR_host`, `CXX_host`, `CC_host`, `LINK_host`, `CXXFLAGS_host` and `LDFLAGS_host` are mentioned in one of the links below).

nodejs/node#32717 seems relevant, as does nodejs/node#24317. The latter mentions [buildroot](http://www.buildroot.org/) getting this right, [here's what they do](https://github.com/buildroot/buildroot/blob/master/package/nodejs/nodejs.mk).

### Notify maintainers

@goibhniu @gilligan @cko @marsam

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[root@nixos-builder:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.74, NixOS, 21.05.3892.70904d4a992 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.05.3892.70904d4a992, unstable-21.11pre323695.9aeeb7574fb"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:

# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142651
