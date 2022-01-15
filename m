From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bison: Test failures while building with qemu-binfmt (e.g. armv7l-linux)
Date: Sat, 15 Jan 2022 09:42:19 +0000
Message-ID: <154308.c1013652272@nixpkgs.nixlore.dev>
In-Reply-To: <154308@nixpkgs.nixlore.dev>
References: <154308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154308#issuecomment-1013652272
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build . -A bison --argstr system armv7l-linux
/nix/store/5gfdg82vbx7pp853098j0s2l96rq87fc-bison-3.8.2
$ file /nix/store/5gfdg82vbx7pp853098j0s2l96rq87fc-bison-3.8.2/bin/bison /nix/store/5gfdg82vbx7pp853098j0s2l96rq87fc-bison-3.8.2/bin/bison: ELF 32-bit LSB executable, ARM, EABI5 version 1 (SYSV), dynamically linked, interpreter /nix/store/jngm0zhvalljnhmavzlgmrccvzfr45l4-glibc-2.33-59/lib/ld-linux-armhf.so.3, for GNU/Linux 2.6.32, not stripped
$ /nix/store/5gfdg82vbx7pp853098j0s2l96rq87fc-bison-3.8.2/bin/bison
/nix/store/5gfdg82vbx7pp853098j0s2l96rq87fc-bison-3.8.2/bin/bison: missing operand
Try '/nix/store/5gfdg82vbx7pp853098j0s2l96rq87fc-bison-3.8.2/bin/bison --help' for more information.
```

```
$ file /run/binfmt/armv7l-linux
/run/binfmt/armv7l-linux: symbolic link to /nix/store/z2mpakccvnaxgwynlidbadgcmk9m7fg9-qemu-arm-binfmt-P-x86_64-unknown-linux-musl/bin/qemu-arm-binfmt-P
$ file /nix/store/z2mpakccvnaxgwynlidbadgcmk9m7fg9-qemu-arm-binfmt-P-x86_64-unknown-linux-musl/bin/qemu-arm-binfmt-P
/nix/store/z2mpakccvnaxgwynlidbadgcmk9m7fg9-qemu-arm-binfmt-P-x86_64-unknown-linux-musl/bin/qemu-arm-binfmt-P: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), statically linked, not stripped
```
