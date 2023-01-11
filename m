From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsMusl.pkgsStatic.bash
Date: Wed, 11 Jan 2023 20:15:09 +0000
Message-ID: <210251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210251
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix build .#pkgsMusl.pkgsStatic.bash

### Build log
```
configure: WARNING: unrecognized options: --enable-static, --disable-shared, --disable-shared
checking build system type... x86_64-unknown-linux-musl
checking host system type... x86_64-unknown-linux-musl

Beginning configuration for bash-5.1-release for x86_64-unknown-linux-musl

checking for x86_64-unknown-linux-musl-gcc... x86_64-unknown-linux-musl-gcc
checking whether the C compiler works... no
configure: error: in `/build/bash-5.1':
configure: error: C compiler cannot create executables
```
Full log at: https://gist.github.com/superherointj/71f946d33174081e4478238d16f39b34

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.3, NixOS, 23.05 (Stoat), 23.05.20230111.6c7b284`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `""`
 - channels(intj): `""`
 - nixpkgs: `/nix/store/xpqdrlg537xbl4q270lzzykljmmbk07k-source`
```

# Additional information

* `.#pkgsStatic.bash` builds. Which is musl. Shouldn't it fail too?
* https://github.com/NixOS/nixpkgs/issues/114510
* Why `.#pkgsStatic.bash` builds but not `.#pkgsMusl.pkgsStatic.bash` ? (pkgsStatic is also musl.)
  - "That is trying to compile static musl with a static musl compiler which is probably not implemented"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210251
