From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] samba: fix cross-compilation
Date: Thu, 18 Feb 2021 11:27:48 +0000
Message-ID: <113263.c781277809@nixpkgs.nixlore.dev>
In-Reply-To: <113263@nixpkgs.nixlore.dev>
References: <113263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113263#issuecomment-781277809
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113263` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

25 packages marked as broken and skipped:

- almanah
- enum4linux
- enum4linux-ng
- far2l
- gnome-recipes
- gnome3.nautilus-python
- kodiPlugins.inputstream-adaptive
- kodiPlugins.joystick
- kodiPlugins.pvr-hdhomerun
- kodiPlugins.pvr-hts
- kodiPlugins.pvr-iptvsimple
- kodiPlugins.steam-controller
- kodiPlugins.vfs-libarchive
- kodiPlugins.vfs-sftp
- pulseaudio-hsphfpd
- pympress
- python37Packages.pysmbc
- python37Packages.python-vlc
- python38Packages.pysmbc
- python38Packages.python-vlc
- python39Packages.pysmbc
- python39Packages.python-vlc
- qemu_full
- samba
- samba4

  1 package failed to build and already failed to build on hydra master:

- ldb: log was empty

2 packages built:

- heimdal (libheimdal)
- tdb

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

heimdal:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/kerberos/heimdal.nix:94:3:
```
   |
94 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/kerberos/heimdal.nix:21:15:
```
   |
21 |   patches = [ ./heimdal-make-missing-headers.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

ldb:

A likely typo in `wafConfigureFlags` argument was found, did you mean `configureFlags`?

Near pkgs/development/libraries/ldb/default.nix:49:3:
```
   |
49 |   wafConfigureFlags = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/ldb/default.nix:57:3:
```
   |
57 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

tdb:

A likely typo in `wafConfigureFlags` argument was found, did you mean `configureFlags`?

Near pkgs/development/libraries/tdb/default.nix:44:3:
```
   |
44 |   wafConfigureFlags = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/tdb/default.nix:49:3:
```
   |
49 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
