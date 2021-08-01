From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wine WOW builds don't support 32-bit gstreamer
Date: Sun, 01 Aug 2021 21:15:12 +0000
Message-ID: <132352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132352
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It seems wine WOW builds don't support 32-bit gstreamer. There are such messages in wine [build](https://hydra.nixos.org/build/149240907) [logs](https://nix-cache.s3.amazonaws.com/log/j2agrpk7rkrssw1rcyxscy8dh2q1kg05-wine-wow-6.0.drv):

```
configure: libhal 32-bit development files not found, no legacy dynamic device support.
configure: libusb-1.0 32-bit development files not found (or too old), USB devices won't be supported.
configure: gstreamer-1.0 base plugins 32-bit development files not found, GStreamer won't be supported.
configure: OSS sound system found but too old (OSSv4 needed), OSS won't be supported.
configure: libcapi20 32-bit development files not found, ISDN won't be supported.
configure: libcups 32-bit development files not found, CUPS won't be supported.
configure: libkrb5 32-bit development files not found (or too old), Kerberos won't be supported.
configure: vkd3d 32-bit development files not found (or too old), Direct3D 12 won't be supported.
```
Not sure about other libs in this list, but missing gstreamer causes errors when games try to play mp3 files.

### Steps To Reproduce
For instance, try to run Morrowind with wine32-full and wineWow-full. With the latter it will have an error in the main menu that says that it can't play mp3 file.

### Expected behavior
Wine WOW is able to run Morrowind.

### Notify maintainers
@avnik @7c6f434c @bendlas

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.5-zen1, NixOS, 21.05.20210731.11c6620 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210707_02dd6bb`
 - channels(root): `"nixos-21.05.1970.11c662074e2"`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/132352
