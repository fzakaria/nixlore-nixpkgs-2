From: "rokk4" <rokk4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: modDirVersion 5.4.89-hardened specified in the Nix expression is wrong, it should be: 5.4.89.a-hardened
Date: Thu, 21 Jan 2021 10:26:31 +0000
Message-ID: <110302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110302
X-GitHub-Login: rokk4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**'
The Kernel update fails with this message.

`...
LD       /build/linux-5.4.89/build/tools/objtool/objtool-in.o
LINK     /build/linux-5.4.89/build/tools/objtool/objtool
make[1]: Leaving directory '/build/linux-5.4.89/build'
Error: modDirVersion 5.4.89-hardened specified in the Nix expression is wrong, it should be: 5.4.89.a-hardened
builder for '/nix/store/m9b2q8p190hg5i1k6sgmv534nrs5qlqf-linux-5.4.89.drv' failed with exit code 1
`

**To Reproduce**
Steps to reproduce the behavior:
1. Be on Linux 5.4.88-hardened, NixOS, 20.09.2578.d7d6f82e869 
2. nixos-rebuild switch

**Expected behavior**
No errors during update.

**Notify maintainers**
@thoughtpolice

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.88-hardened, NixOS, 20.09.2578.d7d6f82e869 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.2610.3d8fa5f7215"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
boot.kernelPackages = pkgs.linuxPackages_hardened;
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110302
