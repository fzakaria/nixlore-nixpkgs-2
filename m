From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `libseccomp` tests fail on `armv7l-linux`
Date: Sat, 29 Oct 2022 19:23:01 +0000
Message-ID: <198515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198515
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

`libseccomp` tests fail when emulating `armv7l-linux` on an `x86_64-linux` host:

```
nix build nixpkgs#legacyPackages.armv7l-linux.libseccomp
```

### Build log

The full build log is [here](https://gist.github.com/Majiir/8198e7f910be06fdd4dc94d431fdc2a5). These are relevant snippets:

```
 batch name: 52-basic-load
 test mode:  c
 test type:  basic
Test 52-basic-load%%001-00001 result:   FAILURE 52-basic-load rc=125
```

```
Regression Test Summary
 tests run: 5382
 tests skipped: 149
 tests passed: 5381
 tests failed: 1
 tests errored: 0
============================================================
FAIL: regression
==================
1 of 1 test failed
==================
```

### Additional context

Build succeeds in these cases on an `x86_64-linux` host:

- Cross-compiling to `armv7l-hf-multiplatform` (`nix build nixpkgs#pkgsCross.armv7l-hf-multiplatform.libseccomp`)
- Cross-compiling to `aarch64-multiplatform` (`nix build nixpkgs#pkgsCross.aarch64-multiplatform.libseccomp`)
- Emulating `aarch64-linux` (`nix build nixpkgs#legacyPackages.aarch64-linux.libseccomp`)

All builds were done with `nixpkgs` at 9ecc270f02b09b2f6a76b98488554dd842797357.

### Notify maintainers

@thoughtpolice 

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.14, NixOS, 22.05 (Quokka), 22.05.20221012.e06bd4b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `""`
 - channels(majiir): `""`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198515
