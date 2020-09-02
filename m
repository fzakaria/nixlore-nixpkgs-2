From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libusb-compat broken on musl
Date: Wed, 02 Sep 2020 05:15:05 +0000
Message-ID: <96947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96947
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After libusb was moved to libusb-compat, it still tried to reference a header patch only requested when compiling with musl. The header in question was not moved with the derivation leaving it in an otherwise empty folder while also being inaccessible to the derivation.

**To Reproduce**
Steps to reproduce the behavior:
1. Attempt to evaluate or build `pkgsMusl.libusb-compat-0_1`, `pkgsStatic.libusb-compat-0_1`, or any package that depends on it.

**Expected behavior**
The derivation successfully evaluates to a `.drv` file in the nix store, optionally followed by building said derivation.

**Screenshots**
```
nix-repl> :u pkgsMusl.libusb-compat-0_1
error: getting attributes of path '/nix/store/r9mm5d4a781s6i64k0ihkqy597w57irh-nixos-20.09pre239318.c59ea8b8a0e/nixos/pkgs/development/libraries/libusb-compat/fix-headers.patch': No such file or directory
```

**Additional context**
This was found while trying to see if Nix was capable of building a completely statically linked NixOS build. While looking, I noticed that the patch file in question hasn't been touched in 4 years. It's fairly simple, but it does have some risk of being outdated.

**Notify maintainers**
No libusb package has any maintainers listed. @jtojnar is the one who made the pull request to move libusb to libusb-compat.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.59, NixOS, 20.09pre239318.c59ea8b8a0e (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09pre239318.c59ea8b8a0e"`
 - channels(angelo): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- pkgsMusl.libusb-compat-0_1
- pkgsStatic.libusb-compat-0_1
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96947
