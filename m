From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cross-compiling Nix is incomplete
Date: Wed, 09 Dec 2020 04:13:39 +0000
Message-ID: <106415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106415
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I cross-compiled Nix using `nix-build '<nixpkgs>' -A pkgs.pkgsCross.remarkable1.nix` and copied the closure over to my tablet, however at least one of the dependencies failed to cross-compile, bash. Here's an example session

**To Reproduce**
```
reMarkable: ~/ nix-env -i /nix/store/7ffamdhnw49fkcdix9bldvl6wvilwikn-nix-2.3.9-armv7l-unknown-linux-gnueabihf
replacing old 'nix-2.3.7pre0_0000000'
installing 'nix-2.3.9-armv7l-unknown-linux-gnueabihf'
building '/nix/store/p5nzpkhrq72w5dmvza2azlvk8cxmg9i2-user-environment.drv'...
created 38 symlinks in user environment
reMarkable: ~/
reMarkable: ~/ nix-channel --update
unpacking channels...
while setting up the build environment: executing '/nix/store/516z50fm1jbpcl32qnzy7kynrh0vl22w-bash-4.4-p23/bin/bash': Exec format error
builder for '/nix/store/2492z962y1cm6l5mr2v72244mqnp6rvh-nixpkgs-21.03pre257666.12beaac9337.drv' failed with exit code 1
error: build of '/nix/store/2492z962y1cm6l5mr2v72244mqnp6rvh-nixpkgs-21.03pre257666.12beaac9337.drv' failed
error: program '/nix/store/7ffamdhnw49fkcdix9bldvl6wvilwikn-nix-2.3.9-armv7l-unknown-linux-gnueabihf/bin/nix-env' failed with exit code 100
reMarkable: ~/
```
@tadfisher let me know if you can replicate this on rM 2.

**Expected behavior**
Nix should cross-compile all of its dependencies correctly.

**Notify maintainers**
@edolstra

**Metadata**
```
system: `"x86_64-linux"`
 - host os: `Linux 5.4.80, NixOS, 21.03pre257339.83cbad92d73 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-21.03pre255513.8ee7c2505f9"`
 - channels(siraben): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106415
