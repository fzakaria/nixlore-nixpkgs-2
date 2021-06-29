From: "h0m1" <h0m1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: arduino-cli does not work with esp32-toolchain
Date: Tue, 29 Jun 2021 09:19:38 +0000
Message-ID: <128604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128604
X-GitHub-Login: h0m1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

If you try to compile an arduino-sketch with arduino-cli for an esp32-board an error message is shown:

```
$ arduino-cli compile
/home/testuser/.arduino15/packages/esp32/tools/xtensa-esp32-elf-gcc/1.22.0-97-gc752ad5-5.2.0/bin/../lib/gcc/xtensa-esp32-elf/5.2.0/../../../../xtensa-esp32-elf/bin/as: error while loading shared libraries: libz.so.1: cannot open shared object file: No such file or directory

Error during build: exit status 1
```

**To Reproduce**
Steps to reproduce the behavior:
1. install arduino-cli: ```nix-env -i arduino-cli```
2. download esp32-toolchain:
```
arduino-cli config init
arduino-cli config add board_manager.additional_urls https://raw.githubusercontent.com/espressif/arduino-esp32/gh-pages/package_esp32_index.json
arduino-cli core install esp32:esp32
```
3. create and compile a sketch
```
arduino-cli sketch new test_sketch
cd test_sketch
arduino-cli -b esp32:esp32:esp32wrover compile
```

**Expected behavior**

compilation without errors

**Additional context**

The esp32-toolchain requires zlib. On Linux a fhsenv is created for arduino-cli that does not contain zlib

**Notify maintainers**

@ryantm 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.45, NixOS, 21.05.1226.f77036342e2 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(root): `"nixos-21.05.1226.f77036342e2, nixos-unstable-21.11pre297244.d2b489b24ae"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128604
