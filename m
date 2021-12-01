From: "jperon" <jperon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild.drv Segmentation fault while upgrading NixOS from 21.05 to 21.11
Date: Wed, 01 Dec 2021 18:12:45 +0000
Message-ID: <148174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148174
X-GitHub-Login: jperon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Failed upgrade from 21.05 to 21.11.

### Steps To Reproduce
Steps to reproduce the behavior:
```console
❯ nix-channel --add https://nixos.org/channels/nixos-21.11-small nixos

❯ nixos-rebuild --upgrade boot
unpacking channels...
these derivations will be built:
  /nix/store/6y9and3ygj8r48b11m49c2pqxrkkljdk-nixos-rebuild.drv
building '/nix/store/6y9and3ygj8r48b11m49c2pqxrkkljdk-nixos-rebuild.drv'...
builder for '/nix/store/6y9and3ygj8r48b11m49c2pqxrkkljdk-nixos-rebuild.drv' failed due to signal 11 (Segmentation fault)
error: build of '/nix/store/6y9and3ygj8r48b11m49c2pqxrkkljdk-nixos-rebuild.drv' failed
building Nix...
building the system configuration...

❯ dmesg | tail
...
[  475.982535] bash[5863]: segfault at 4e7000 ip 00007ffff7f32631 sp 00007fffffffe198 error 6 in libc-2.33.so[7ffff7e20000+143000]
[  475.982559] Code: 6f 56 20 f3 0f 6f 5e 30 f3 0f 6f 66 40 f3 0f 6f 6e 50 f3 0f 6f 76 60 f3 0f 6f 7e 70 48 8d b6 80 00 00 00 48 81 ea 80 00 00 00 <66> 0f e7 07 66 0f e7 4f 10 66 0f e7 57 20 66 0f e7 5f 30 66 0f e7
[  482.812929] nix-instantiate[5950]: segfault at 55c6dd0d6000 ip 00007fa4e830e649 sp 00007ffe891dded8 error 6 in libc-2.33.so[7fa4e81fc000+143000]
[  482.812953] Code: 0f 6f 7e 70 48 8d b6 80 00 00 00 48 81 ea 80 00 00 00 66 0f e7 07 66 0f e7 4f 10 66 0f e7 57 20 66 0f e7 5f 30 66 0f e7 67 40 <66> 0f e7 6f 50 66 0f e7 77 60 66 0f e7 7f 70 48 8d bf 80 00 00 00
[  483.511015] nix-build[5973]: segfault at 56512e813000 ip 00007f367a597649 sp 00007ffdd44c0078 error 6 in libc-2.33.so[7f367a485000+143000]
[  483.511040] Code: 0f 6f 7e 70 48 8d b6 80 00 00 00 48 81 ea 80 00 00 00 66 0f e7 07 66 0f e7 4f 10 66 0f e7 57 20 66 0f e7 5f 30 66 0f e7 67 40 <66> 0f e7 6f 50 66 0f e7 77 60 66 0f e7 7f 70 48 8d bf 
80 00 00 00
```
### Expected behavior

Successful upgrade to 21.11.

### Additional context

 (on a pc with `VIA Nano U3100` cpu).

### Notify maintainers

### Metadata

With 21.11 channel:
```console
❯ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.08 MiB download, 0.44 MiB unpacked):
  /nix/store/0wxn3wnk6qiv5kzl0w8abv9jzh8szgqz-bash-interactive-5.1-p8-dev
  /nix/store/5xwvhw1maymf68qp44mhyvcykprxc5cx-expand-response-params
  /nix/store/7z5ai3qarfa3xvw0rfpy9dnqqilwjppf-binutils-wrapper-2.35.2
  /nix/store/da9l6ifizmh883j94gzx5n51h8lrrp00-gcc-wrapper-10.3.0
  /nix/store/mq9pycra4p4i0gl79gxwzw603dx49n72-stdenv-linux
copying path '/nix/store/0wxn3wnk6qiv5kzl0w8abv9jzh8szgqz-bash-interactive-5.1-p8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5xwvhw1maymf68qp44mhyvcykprxc5cx-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/7z5ai3qarfa3xvw0rfpy9dnqqilwjppf-binutils-wrapper-2.35.2' from 'https://cache.nixos.org'...
copying path '/nix/store/da9l6ifizmh883j94gzx5n51h8lrrp00-gcc-wrapper-10.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/mq9pycra4p4i0gl79gxwzw603dx49n72-stdenv-linux' from 'https://cache.nixos.org'...
[1]    9713 segmentation fault (core dumped)  nix-shell -p nix-info --run "nix-info -m"
```
After coming back to 21.05 channel:
```console
❯ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.40 MiB download, 1.99 MiB unpacked):
  /nix/store/1bpw671p7r93sp3sbdxq9ly6h4npx5ff-bash-interactive-4.4-p23-dev
  /nix/store/bbcia12cv22icfa11i8q9q91rc48cjfq-patchelf-0.13
  /nix/store/cxfgrmc14hd8dji8dhbbzrbyrdkdai91-stdenv-linux
  /nix/store/f9592ghi61h9q590f6hav7vw1nykl5h8-gcc-wrapper-10.3.0
  /nix/store/lqmjh9fbiak5cb5ay14sk8jvjv4i5i3v-expand-response-params
  /nix/store/qirh7zw1qidj4f128nq3hj3hxv8svksr-gnumake-4.3
  /nix/store/xlhqd5q7rc82s20l83zcrq90vi0ygc6d-binutils-wrapper-2.35.1
copying path '/nix/store/1bpw671p7r93sp3sbdxq9ly6h4npx5ff-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lqmjh9fbiak5cb5ay14sk8jvjv4i5i3v-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/qirh7zw1qidj4f128nq3hj3hxv8svksr-gnumake-4.3' from 'https://cache.nixos.org'...
copying path '/nix/store/xlhqd5q7rc82s20l83zcrq90vi0ygc6d-binutils-wrapper-2.35.1' from 'https://cache.nixos.org'...
copying path '/nix/store/bbcia12cv22icfa11i8q9q91rc48cjfq-patchelf-0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/f9592ghi61h9q590f6hav7vw1nykl5h8-gcc-wrapper-10.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/cxfgrmc14hd8dji8dhbbzrbyrdkdai91-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.05.4410.68b8c58a04e (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.05.4410.68b8c58a04e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148174
