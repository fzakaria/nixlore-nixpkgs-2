From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsCross: binary names of binutils passed to nativeBuildInputs are prefixed with "armv7l-unknown-linux-gnueabihf-"
Date: Sat, 12 Dec 2020 17:07:42 +0000
Message-ID: <106766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106766
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

The bin/ of the binutils drv passed as nativeBuildInput in pkgsCross derivations contains the following:
```
[nix-shell:~/Projects/nixpkgs]$ l /nix/store/6x6csr0s7fvdjd13d6qbyyiqzk7f4sh8-armv7l-unknown-linux-gnueabihf-binutils-2.31.1/bin/
total 7.7M
-r-xr-xr-x 1 root root  38K 1970-01-01 01:00 armv7l-unknown-linux-gnueabihf-addr2line
-r-xr-xr-x 1 root root  79K 1970-01-01 01:00 armv7l-unknown-linux-gnueabihf-ar
-r-xr-xr-x 1 root root 759K 1970-01-01 01:00 armv7l-unknown-linux-gnueabihf-as
-r-xr-xr-x 1 root root  37K 1970-01-01 01:00 armv7l-unknown-linux-gnueabihf-c++filt
-r-xr-xr-x 1 root root 4.4M 1970-01-01 01:00 armv7l-unknown-linux-gnueabihf-dwp
-r-xr-xr-x 1 root root  45K 1970-01-01 01:00 armv7l-unknown-linux-gnueabihf-elfedit
-r-xr-xr-x 1 root root 112K 1970-01-01 01:00 armv7l-unknown-linux-gnueabihf-gprof
lrwxrwxrwx 1 root root   37 1970-01-01 01:00 armv7l-unknown-linux-gnueabihf-ld -> armv7l-unknown-linux-gnueabihf-ld.bfd
-r-xr-xr-x 1 root root 774K 1970-01-01 01:00 armv7l-unknown-linux-gnueabihf-ld.bfd
-r-xr-xr-x 1 root root 7.2M 1970-01-01 01:00 armv7l-unknown-linux-gnueabihf-ld.gold
-r-xr-xr-x 1 root root  54K 1970-01-01 01:00 armv7l-unknown-linux-gnueabihf-nm
-r-xr-xr-x 1 root root 202K 1970-01-01 01:00 armv7l-unknown-linux-gnueabihf-objcopy
-r-xr-xr-x 1 root root 368K 1970-01-01 01:00 armv7l-unknown-linux-gnueabihf-objdump
-r-xr-xr-x 1 root root  79K 1970-01-01 01:00 armv7l-unknown-linux-gnueabihf-ranlib
-r-xr-xr-x 1 root root 594K 1970-01-01 01:00 armv7l-unknown-linux-gnueabihf-readelf
-r-xr-xr-x 1 root root  42K 1970-01-01 01:00 armv7l-unknown-linux-gnueabihf-size
-r-xr-xr-x 1 root root  42K 1970-01-01 01:00 armv7l-unknown-linux-gnueabihf-strings
-r-xr-xr-x 1 root root 202K 1970-01-01 01:00 armv7l-unknown-linux-gnueabihf-strip
```
These are x86_64 ELFs as they should be:
```
[nix-shell:~/Projects/nixpkgs]$ file `which armv7l-unknown-linux-gnueabihf-nm`
/nix/store/6x6csr0s7fvdjd13d6qbyyiqzk7f4sh8-armv7l-unknown-linux-gnueabihf-binutils-2.31.1/bin/armv7l-unknown-linux-gnueabihf-nm: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/qvf11lymvw6n8g66xgj1wsm28z1viqdv-glibc-2.30/lib/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, not stripped
```
but their names have been prefixed.

This causes pkgsCross.mesa to fail because it can't find `nm` (because it's `armv7l-unknown-linux-gnueabihf-nm`).

**To Reproduce**
Steps to reproduce the behavior:
```
[atemu@HEPHAISTOS nixpkgs]$ nix-shell -A hello --run nm
nm: 'a.out': No such file
[atemu@HEPHAISTOS nixpkgs]$ nix-shell -A pkgsCross.armv7l-hf-multiplatform.hello --run nm
/tmp/nix-shell-2575-0/rc: line 1: nm: command not found
[atemu@HEPHAISTOS nixpkgs]$ nix-shell -A pkgsCross.armv7l-hf-multiplatform.hello --run armv7l-unknown-linux-gnueabihf-nm
armv7l-unknown-linux-gnueabihf-nm: 'a.out': No such file
```
**Expected behavior**
A clear and concise description of what you expected to happen.

The bin/ should look just like the regular, native binutils' bin/:
```
[nix-shell:~/Projects/nixpkgs]$ l /nix/store/ivmds12g88jbjf8famgwkj36a4rrfcy6-binutils-2.31.1/bin/
total 7.6M
-r-xr-xr-x  2 root root  38K 1970-01-01 01:00 addr2line
-r-xr-xr-x  2 root root  79K 1970-01-01 01:00 ar
-r-xr-xr-x  2 root root 440K 1970-01-01 01:00 as
-r-xr-xr-x  2 root root  37K 1970-01-01 01:00 c++filt
-r-xr-xr-x  2 root root 4.4M 1970-01-01 01:00 dwp
-r-xr-xr-x  2 root root  45K 1970-01-01 01:00 elfedit
-r-xr-xr-x  2 root root 112K 1970-01-01 01:00 gprof
lrwxrwxrwx 59 root root    6 1970-01-01 01:00 ld -> ld.bfd
-r-xr-xr-x  2 root root 1.6M 1970-01-01 01:00 ld.bfd
-r-xr-xr-x  2 root root 7.2M 1970-01-01 01:00 ld.gold
-r-xr-xr-x  2 root root  54K 1970-01-01 01:00 nm
-r-xr-xr-x  2 root root 202K 1970-01-01 01:00 objcopy
-r-xr-xr-x  2 root root 368K 1970-01-01 01:00 objdump
-r-xr-xr-x  2 root root  79K 1970-01-01 01:00 ranlib
-r-xr-xr-x  2 root root 594K 1970-01-01 01:00 readelf
-r-xr-xr-x  2 root root  42K 1970-01-01 01:00 size
-r-xr-xr-x  2 root root  42K 1970-01-01 01:00 strings
-r-xr-xr-x  2 root root 202K 1970-01-01 01:00 strip
```
**Additional context**
Add any other context about the problem here.

https://github.com/NixOS/nixpkgs/issues/106759

**Notify maintainers**

@Ericson2314

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106766
