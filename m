From: "dev-null-undefined" <dev-null-undefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glibc conflict between libzip and zlib
Date: Wed, 27 Apr 2022 11:19:51 +0000
Message-ID: <170609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170609
X-GitHub-Login: dev-null-undefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
There seems to be a conflict between libzip and zlib which results into glibc "not working"

### Steps To Reproduce
Steps to reproduce the behavior:
```bash
#!/bin/sh
FHS=$(cat << EOF | bash
nix-build --no-out-link -E 'with import <nixpkgs> {};
  buildFHSUserEnv {
    name = "fhs";
    targetPkgs = p: with p; [ libzip zlib bash ];
    runScript = "bash";
  }
'
EOF
)
"$FHS/bin/fhs"
```
I have tested a few packages and all had the same error message for example running `curl` will result into
```
curl: /usr/lib/libc.so.6: version `GLIBC_2.34' not found (required by curl)
curl: /usr/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/a66ajxprir5fby8qk1q4ghk6kcssj2pi-curl-7.82.0/lib/libcurl.so.4)
curl: /usr/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/v8vpzh3slc5hm4d9id5bim4dsb4d2ndh-openssl-1.1.1n/lib/libcrypto.so.1.1)
curl: /usr/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/vi108c0aja73igb6ls7sn1dhlakyq0rp-zstd-1.5.2/lib/libzstd.so.1)
curl: /usr/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/08knm638413jpx9bmvdb4f510wpwhayf-libkrb5-1.19.2/lib/libkrb5.so.3)
curl: /usr/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/08knm638413jpx9bmvdb4f510wpwhayf-libkrb5-1.19.2/lib/libkrb5support.so.0)
```
### Expected behavior
fhs environment with all packages working

### Screenshots
![image](https://user-images.githubusercontent.com/50732964/165506823-fe4d25a6-3528-4158-b220-dda3e61e3148.png)
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5`
 - channels(root): `"nixos, nixos-hardware, nixos-stable-21.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170609
