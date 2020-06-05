From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libreoffice build failure on master
Date: Fri, 05 Jun 2020 08:13:17 +0000
Message-ID: <89524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89524
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Building `libreoffice-still` and therefore also 'libreoffice` fails on `master`.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix build -f https://github.com/NixOS/nixpkgs/archive/cc7eaae.tar.gz libreoffice`
2. Build fails with:
```log
  checking for gtk+-2.0 >= 2.18.0 gdk-pixbuf-2.0 >= 2.2 ... no
  configure: error: requirements to build the gtk-plugin not met. Use --disable-gtk or install the missing packages
```
[libreoffice-6.3.5.2.log](https://github.com/NixOS/nixpkgs/files/4734749/libreoffice-6.3.5.2.log)

**Expected behavior**
The build succeeds.

**Additional context**
Bisecting show da540dbb7019e6a7f87ab28dbd6da5d16f13c32d (#89395) as the first failing commit.
```
da540dbb7019e6a7f87ab28dbd6da5d16f13c32d is the first bad commit
commit da540dbb7019e6a7f87ab28dbd6da5d16f13c32d
Author: Peter Hoeg <peter@hoeg.com>
Date:   Wed Jun 3 15:15:17 2020 +0800

    libreoffce-qt: init at 6.4.3.2

 pkgs/applications/office/libreoffice/default.nix | 76 ++++++++++++++++++------
 pkgs/top-level/all-packages.nix                  |  8 +++
 2 files changed, 66 insertions(+), 18 deletions(-)
```
**Notify maintainers**
@7c6f434c @peterhoeg

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.15, NixOS, 20.09pre227577.135073a87b7 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.5`
 - channels(root): `"nixos-20.09pre228204.467ce5a9f45"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- libreoffice-still
- libreoffice
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89524
