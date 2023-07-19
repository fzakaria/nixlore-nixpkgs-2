From: "hervyqa" <hervyqa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: testdisk-qt: qphotorec desktop application doesn't appear in the launcher menu
Date: Wed, 19 Jul 2023 22:16:06 +0000
Message-ID: <244419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244419
X-GitHub-Login: hervyqa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The problem is that `qphotorec.desktop` doesn't show its application icon because it uses the path `/usr/bin/qphotorec` which NixOS uses `/run/current-system/sw/bin/qphotorec`. So, it doesn't appear in the launcher menu.
`qphotorec.desktop` should just use `Exec=qphotorec`.

Current qphotorec.desktop:
https://git.cgsecurity.org/cgit/testdisk/tree/linux/qphotorec.desktop

```
[Desktop Entry]
Type=Application
Version=1.0
Name=QPhotoRec
GenericName=Data Recovery Utility
Icon=qphotorec
TryExec=/usr/bin/qphotorec
Exec=/usr/bin/qphotorec %F
Terminal=false
Categories=System;Filesystem;Qt;
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. install `testdisk-qt`

### Expected behavior
QPhotoRec application doesn't appear in the launcher menu

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

How to fix:  (need patch)
Rename `Exec=/usr/bin/qphotorec` to `Exec=photorec`

```
[Desktop Entry]
Type=Application
Version=1.0
Name=QPhotoRec
GenericName=Data Recovery Utility
Icon=qphotorec
TryExec=qphotorec
Exec=qphotorec %F
Terminal=false
Categories=System;Filesystem;Qt;
```

I have reported via the forum but have not been approved by the moderator.
https://forum.cgsecurity.org/phpBB3/viewtopic.php?t=12396

![Screenshot_20230720_051301](https://github.com/NixOS/nixpkgs/assets/45872139/0c4e154c-02c9-49b1-948b-2f9de681a2d6)

### Notify maintainers

@fgaz @edolstra 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.3, NixOS, 23.05 (Stoat), 23.05.1998.f64b9738da8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(hervyqa): `""`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244419
