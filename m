From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't build mesa with `override stdenv llvmPackages_10.lldClang`
Date: Fri, 10 Jul 2020 06:51:25 +0000
Message-ID: <92828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92828
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I can't build mesa with llvmPackages_10.lldClang set as my CC for my stdenv. Might be related to #39936 ?

**To Reproduce**
Try building the expression below
```nix
with import <nixpkgs> {overlays = [];};
mesa.override {
  stdenv = overrideCC stdenv llvmPackages_10.lldClang;
}
```
**Expected behavior**
It is expected to build

**Additional context**
mako and wl-clipboard build fine.

**Notify maintainers**
@primeos @vcunat

**Metadata**
 - system: `"aarch64-linux"`
 - host os: `Linux 5.8.0-rc1-10+, NixOS, 20.09pre233323.dc80d7bc4a2 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.09pre233323.dc80d7bc4a2, stable-20.03.2491.6a00eba02a3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
attribute: mesa
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92828
