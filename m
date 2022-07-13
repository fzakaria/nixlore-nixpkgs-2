From: "Gooberpatrol66" <Gooberpatrol66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: package does not uninstall completely on gentoo
Date: Wed, 13 Jul 2022 23:37:25 +0000
Message-ID: <181415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181415
X-GitHub-Login: Gooberpatrol66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
the kdeconnect-kde package leaves some sort of residue after uninstallation that causes the gentoo package to crash if launched
```
nathan@gentoodesktop ~ $ kdeconnect-app
Cannot mix incompatible Qt library (5.15.3) with this library (5.15.5)
Aborted (core dumped)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-env --install kdeconnect-kde
2. nix-env --remove kdeconnect-kde
3. emerge kdeconnect
4. kdeconnect-app

### Expected behavior
App launches

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
The gentoo kdeconnect app trying to read from /nix/store:
```
nathan@gentoodesktop ~ $ strace kdeconnect-app 2>&1 | grep /nix/store
readlink("/nix/store", 0x7ffd32577e90, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/rxpcyfdww3qk0jpfv5hirpkbrmn3idj6-konsole-22.04.2", 0x7ffd32577e90, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/rxpcyfdww3qk0jpfv5hirpkbrmn3idj6-konsole-22.04.2/lib", 0x7ffd32577e90, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/rxpcyfdww3qk0jpfv5hirpkbrmn3idj6-konsole-22.04.2/lib/qt-5.15.3", 0x7ffd32577e90, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/rxpcyfdww3qk0jpfv5hirpkbrmn3idj6-konsole-22.04.2/lib/qt-5.15.3/plugins", 0x7ffd32577e90, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store", 0x7ffd32577e90, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/c58i4kd3f1ifjm17vslkafhvxa1xqpca-kio-5.95.0", 0x7ffd32577e90, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/c58i4kd3f1ifjm17vslkafhvxa1xqpca-kio-5.95.0/lib", 0x7ffd32577e90, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/c58i4kd3f1ifjm17vslkafhvxa1xqpca-kio-5.95.0/lib/qt-5.15.3", 0x7ffd32577e90, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/c58i4kd3f1ifjm17vslkafhvxa1xqpca-kio-5.95.0/lib/qt-5.15.3/plugins", 0x7ffd32577e90, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store", 0x7ffd32577e90, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/a56z0l8q181qirzrr01s5pjs08x1d76q-phonon-4.11.1", 0x7ffd32577e90, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/a56z0l8q181qirzrr01s5pjs08x1d76q-phonon-4.11.1/lib", 0x7ffd32577e90, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/a56z0l8q181qirzrr01s5pjs08x1d76q-phonon-4.11.1/lib/qt-5.15.3", 0x7ffd32577e90, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/a56z0l8q181qirzrr01s5pjs08x1d76q-phonon-4.11.1/lib/qt-5.15.3/plugins", 0x7ffd32577e90, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store", 0x7ffd32577e90, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/qa5fiw07qzspnd3krrrlhg29fk2cdnsh-kxmlgui-5.95.0-bin", 0x7ffd32577e90, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/qa5fiw07qzspnd3krrrlhg29fk2cdnsh-kxmlgui-5.95.0-bin/lib", 0x7ffd32577e90, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/qa5fiw07qzspnd3krrrlhg29fk2cdnsh-kxmlgui-5.95.0-bin/lib/qt-5.15.3", 0x7ffd32577e90, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/qa5fiw07qzspnd3krrrlhg29fk2cdnsh-kxmlgui-5.95.0-bin/lib/qt-5.15.3/plugins", 0x7ffd32577e90, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store", 0x7ffd32577e90, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/g30ncx3v7l823hzrl7sbz6islhqb1bfd-ktextwidgets-5.95.0-bin", 0x7ffd32577e90, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/g30ncx3v7l823hzrl7sbz6islhqb1bfd-ktextwidgets-5.95.0-bin/lib", 0x7ffd32577e90, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/g30ncx3v7l823hzrl7sbz6islhqb1bfd-ktextwidgets-5.95.0-bin/lib/qt-5.15.3", 0x7ffd32577e90, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/g30ncx3v7l823hzrl7sbz6islhqb1bfd-ktextwidgets-5.95.0-bin/lib/qt-5.15.3/plugins", 0x7ffd32577e90, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store", 0x7ffd32577e90, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/vhkkljm7f0ny64p311fmkkyx7vrgys3l-kcompletion-5.95.0", 0x7ffd32577e90, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/vhkkljm7f0ny64p311fmkkyx7vrgys3l-kcompletion-5.95.0/lib", 0x7ffd32577e90, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/vhkkljm7f0ny64p311fmkkyx7vrgys3l-kcompletion-5.95.0/lib/qt-5.15.3", 0x7ffd32577e90, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/vhkkljm7f0ny64p311fmkkyx7vrgys3l-kcompletion-5.95.0/lib/qt-5.15.3/plugins", 0x7ffd32577e90, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store", 0x7ffd32577e90, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/1rqkf5iwq5qjzcphf90xyv0s0il8pzlv-sonnet-5.95.0-bin", 0x7ffd32577e90, 1023) = -1 EINVAL (Invalid argument)
...
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
``` 
- system: `"x86_64-linux"`
 - host os: `Linux 5.15.41-gentoo-x86_64, Gentoo, noversion, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(nathan): `"nixgl, nixpkgs"`
 - nixpkgs: `/home/nathan/.nix-defexpr/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181415
