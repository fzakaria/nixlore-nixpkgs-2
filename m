From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Noto Fonts CJK fails to build
Date: Sat, 22 Jan 2022 17:27:05 +0000
Message-ID: <156180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156180
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When building my NixOS configuration, `w5r4h4cn7i6yk3xjhhvd7zv28xbbjydj-noto-fonts-cjk-sans-2.004.drv` failed to build.
I’m using `nixos-unstable` as my nixpkgs branch.

 Error logs (click to expand)
```none
error: builder for '/nix/store/wx4spfncy8jfxirzqr1izj242p3dgywv-source.drv' failed with exit code 1;
       last 10 log lines:
       >                                  Dload  Upload   Total   Spent    Left  Speed
       > 100   162  100   162    0     0    154      0  0:00:01  0:00:01 --:--:--   154
       > 100  413M    0  413M    0     0   323k      0 --:--:--  0:21:50 --:--:--  317k
       > unpacking source archive /build/9f7f3c38eab63e1d1fddd8d50937fe4f1eacdb1d.tar.gz
       >
       > gzip: stdin: unexpected end of file
       > tar: Unexpected EOF in archive
       > tar: Unexpected EOF in archive
       > tar: Error is not recoverable: exiting now
       > do not know how to unpack source archive /build/9f7f3c38eab63e1d1fddd8d50937fe4f1eacdb1d.tar.gz
       For full logs, run 'nix log /nix/store/wx4spfncy8jfxirzqr1izj242p3dgywv-source.drv'.
error: 1 dependencies of derivation '/nix/store/w5r4h4cn7i6yk3xjhhvd7zv28xbbjydj-noto-fonts-cjk-sans-2.004.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bdnwibjnj6xwwf1hd85nshsjn2l9d9mn-fc-00-nixos-cache.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9cw9clp87vgxk768gfmnwirk5plz5s10-xserver.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/krbb4hzw6ca5c9icqx3nwd5nncz54lx5-fontconfig-conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a0k1z3aybp3y8bzad3g2b84f9n24rkbg-unit-display-manager.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dqm0ygz05dn7xscdcpv1049q3n5i75s3-fontconfig-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wbilm4sk2gkxgq3njar7bapwjbfswddh-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dfzfg8ypkbh3jmfxf3l17cms5al50ac0-nixos-system-buggeryyacht-nixos-22.05.20220119.6d82152.drv' failed to build
```
### Steps To Reproduce
Build the flake `github:schuelermine/nixos-configuration/81c34993dff48950d17ab476f4a09f8f39596001`

### Expected behavior
The system is buildt

### Notify maintainers

@mathnerd314
@emilazy

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```none
0 /etc/nixos $ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.0, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0pre20211217_6e6e998`
 - channels(root): `"nixos, nixpkgs"`
 - channels(anselmschueler): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156180
