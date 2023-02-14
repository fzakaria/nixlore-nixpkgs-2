From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zram-generator is not using rust platform correctly
Date: Tue, 14 Feb 2023 07:55:19 +0000
Message-ID: <216276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216276
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
zram-generator should probably use `buildRustPackage` and call `make` on top of that or should include more from the rust platform to correctly build it in every situation. The primary issue here is that cross-compilation is ignored.

This effectively breaks zram when cross-compiling NixOS.

### Steps To Reproduce
```console
$ nix build nixpkgs#pkgsCross.armv7l-hf-multiplatform.zram-generator
$ file result/lib/systemd/system-generators/zram-generator
result/lib/systemd/system-generators/zram-generator: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/lqz6hmd86viw83f9qll2ip87jhb7p1ah-glibc-2.35-224/lib/ld-linux-x86-64.so.2, for GNU/Linux 3.10.0, not stripped
```

### Expected behavior
It should cross-compile.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@NickCao

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.8, NixOS, 23.05 (Stoat), 23.05.20230213.f1f9ae6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216276
