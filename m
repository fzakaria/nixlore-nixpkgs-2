From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libseccomp does not cross compile
Date: Fri, 04 Sep 2020 12:45:18 +0000
Message-ID: <97117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97117
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Tried cross compiling `libseccomp` for the raspberry pi. Didn't work.

**To Reproduce**
1. `nix-shell -p pkgsCross.raspberryPi.libseccomp`

```
[…]
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking whether make supports nested variables... (cached) yes
checking for linux/seccomp.h... yes
checking for cython3... no
checking for cython... no
checking for armv6l-unknown-linux-gnueabihf-gperf... no
checking for gperf... no
configure: error: please install gperf
builder for '/nix/store/3v5likmzzdkjn5q7zszh0g64klrmxj41-libseccomp-2.5.0-armv6l-unknown-linux-gnueabihf.drv' failed with exit code 1
```

**Expected behavior**

`gperf` must be declared as `nativeBuildInput`. Therefore, `nix-shell -p pkgsCross.raspberryPi.libseccomp.overrideAttrs(old: {nativeBuildInputs = [gperf]})` works.

**Notify maintainers**

@thoughtpolice 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.5-arch1-1, Arch Linux, noversion`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(piegames): `"home-manager, nixpkgs-20.09pre241765.7bc3a08d3a4"`
 - nixpkgs: `/home/piegames/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97117
