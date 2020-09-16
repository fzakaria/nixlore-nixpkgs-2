From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd depends on different derivation of systemd
Date: Wed, 16 Sep 2020 12:26:27 +0000
Message-ID: <98094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98094
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Installing systemd pulls 2 different derivations of systemd

**To Reproduce**
Steps to reproduce the behavior:
1. 
```
nix-env -iA systemd -f https://github.com/NixOS/nixpkgs/archive/release-20.09.tar.gz # or `master`
```

2.
```
# ls -ld /nix/store/*systemd*
dr-xr-xr-x    3 root     root          4096 Jan  1  1970 /nix/store/jv6bw65cp3z782gy6iwwd6jsmnw8grwk-systemd-246-man
dr-xr-xr-x    7 root     root          4096 Jan  1  1970 /nix/store/kmlzasz1lbkigpirk4vwyg14g206wq18-systemd-246
dr-xr-xr-x    7 root     root          4096 Jan  1  1970 /nix/store/lkzflryr02ahapqln1cwrkkhncwfb91y-systemd-246
```
3.
```
# du -sh /nix/store/lkzflryr02ahapqln1cwrkkhncwfb91y-systemd-246 /nix/store/kmlzasz1lbkigpirk4vwyg14g206wq18-systemd-246
27.5M   /nix/store/lkzflryr02ahapqln1cwrkkhncwfb91y-systemd-246
27.7M   /nix/store/kmlzasz1lbkigpirk4vwyg14g206wq18-systemd-246
```
4.
```
# nix path-info -r /nix/store/kmlzasz1lbkigpirk4vwyg14g206wq18-systemd-246 | grep systemd
/nix/store/kmlzasz1lbkigpirk4vwyg14g206wq18-systemd-246
/nix/store/lkzflryr02ahapqln1cwrkkhncwfb91y-systemd-246
```

Investigating further, it seems that libsystemd-shared depends on cryptsetup, which depends on devmapper which depends on udev from another systemd store. it can be confirmed by going up the library chain with `ldd` and `readelf -d`
5.
```
/nix/store/kmlzasz1lbkigpirk4vwyg14g206wq18-systemd-246/lib/systemd/libsystemd-shared-246.so
/nix/store/gn8cibqbzvdz7yqgg6har1p4598fc0bk-cryptsetup-2.3.3/lib/libcryptsetup.so.12
/nix/store/rglz8psiy8r8qhlpy747pf5xxdbyq1yd-lvm2-2.03.10-lib/lib/libdevmapper.so.1.02
/nix/store/lkzflryr02ahapqln1cwrkkhncwfb91y-systemd-246/lib/libudev.so.1
```

**Additional context**

Truth to be told, I'm running nixos in a podman container (`podman run -it --rm nixos/nix:latest`).

**Notify maintainers**

@flokli @edolstra

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.8-arch1-1, Alpine Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixpkgs-20.09pre228453.dcb64ea42e6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98094
