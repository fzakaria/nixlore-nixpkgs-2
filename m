From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The `libc.so` file of `glibc` is not a shared object.
Date: Thu, 07 Sep 2023 17:59:22 +0000
Message-ID: <253889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253889
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `libc.so` file of `glibc` is not a shared object.
This breaks applications which are linked against `libc.so` instead of `libc.so.6`.

### Steps To Reproduce

1. Get a reference to a `glibc` derivation: `nix build nixpkgs#glibc.out`
2. Check the `libc.so`: `cat result/lib/libc.so`

Let's inspect the `libc.so` of the `glibc` packages I've currently accumulated on my system:
```sh
$ file /nix/store/*glibc*/lib/libc.so
/nix/store/0rqqazavaivpjkqzscrdyp9y8v49a3bs-glibc-2.35-224/lib/libc.so:                        ASCII text
/nix/store/1n2l5law9g3b77hcfyp50vrhhssbrj5g-glibc-2.37-8/lib/libc.so:                          ASCII text
/nix/store/1x4ijm9r1a88qk7zcmbbfza324gx1aac-glibc-2.37-8/lib/libc.so:                          ASCII text
/nix/store/2fdx158c9wrnv7pp6k23h1bp0raqcgx1-glibc-2.35-224/lib/libc.so:                        ASCII text
/nix/store/2ivgbjfdidzajnfxjjvw1js45x94i7c5-bootstrap-stage0-glibc-bootstrapFiles/lib/libc.so: ASCII text
/nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib/libc.so:                          ASCII text
/nix/store/8bmp6r3a0xfha3wj36phlc47clh9w81l-glibc-2.35-224/lib/libc.so:                        ASCII text
/nix/store/8xk4yl1r3n6kbyn05qhan7nbag7npymx-glibc-2.35-224/lib/libc.so:                        ASCII text
/nix/store/9bv5a53by980plrsr8js6hj8g8486nbf-glibc-2.37-8/lib/libc.so:                          ASCII text
/nix/store/9jzv69fqq5mjfiry23sm4znyh29j5xfx-glibc-multi-2.37-8/lib/libc.so:                    symbolic link to /nix/store/1n2l5law9g3b77hcfyp50vrhhssbrj5g-glibc-2.37-8/lib/libc.so
/nix/store/9la894yvmmksqlapd4v16wvxpaw3rg70-glibc-2.37-8/lib/libc.so:                          ASCII text
/nix/store/9zh05clchmramk2gj35fb3sa3ygw89i1-glibc-multi-2.37-8/lib/libc.so:                    symbolic link to /nix/store/wpgrc564ys39vbyv0m50qxmq8dvhi7cc-glibc-2.37-8/lib/libc.so
/nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib/libc.so:                          ASCII text
/nix/store/76l4v99sk83ylfwkz8wmwrm4s8h73rhd-glibc-2.35-224/lib/libc.so:                        ASCII text
/nix/store/ac29x9vp6mzx15jd0c53k610liiarz17-bootstrap-stage0-glibc-bootstrapFiles/lib/libc.so: ASCII text
/nix/store/b2hc0i92l22ir2kavnjn3z5z6mzabbvm-glibc-2.34-210/lib/libc.so:                        ASCII text
/nix/store/bg2bd2v3bpajpspwn3il3iaj999yh6z3-glibc-2.37-8/lib/libc.so:                          ASCII text
/nix/store/c35hf8g5b9vksadym9dbjrd6p2y11m8h-glibc-2.35-224/lib/libc.so:                        ASCII text
/nix/store/dg8mpqqykmw9c7l0bgzzb5znkymlbfjw-glibc-2.37-8/lib/libc.so:                          ASCII text
/nix/store/dp8n4k1ga9b5kbwrymwh5p6r8xpyd5ni-glibc-2.37-8/lib/libc.so:                          ASCII text
/nix/store/h3yrd0izxkgplqr21135p7zp9yli3z3w-glibc-2.37-8/lib/libc.so:                          ASCII text
/nix/store/ibp4camsx1mlllwzh32yyqcq2r2xsy1a-glibc-2.37-8/lib/libc.so:                          ASCII text
/nix/store/j7fccbb74s2v5hip0a7i87wrrpjs2knp-glibc-multi-2.37-8/lib/libc.so:                    symbolic link to /nix/store/1x4ijm9r1a88qk7zcmbbfza324gx1aac-glibc-2.37-8/lib/libc.so
/nix/store/jfl5q7k8mnh4cwmjx2rp0agzhsrif7gs-glibc-2.35-224/lib/libc.so:                        ASCII text
/nix/store/k2jzl4b3fh5y5yh4xafvqrb78a060n53-glibc-2.35-224/lib/libc.so:                        ASCII text
/nix/store/lqz6hmd86viw83f9qll2ip87jhb7p1ah-glibc-2.35-224/lib/libc.so:                        ASCII text
/nix/store/rrp5h6hmrzn6xx4mmq1lzrrqij548gjk-glibc-multi-2.37-8/lib/libc.so:                    symbolic link to /nix/store/yaz7pyf0ah88g2v505l38n0f3wg2vzdj-glibc-2.37-8/lib/libc.so
/nix/store/v4l6aw8km4g2qpc4ysbsbjxcnn7my3fh-glibc-2.37-8/lib/libc.so:                          ASCII text
/nix/store/wjvj3dsyr4c1bqw1z1zqrla0yc52l7r7-glibc-multi-2.35-224/lib/libc.so:                  symbolic link to /nix/store/8xk4yl1r3n6kbyn05qhan7nbag7npymx-glibc-2.35-224/lib/libc.so
/nix/store/wpgrc564ys39vbyv0m50qxmq8dvhi7cc-glibc-2.37-8/lib/libc.so:                          ASCII text
/nix/store/xhi9f9gw4ycpikw15jgfkcwv679xp44x-glibc-2.35-224/lib/libc.so:                        ASCII text
/nix/store/yaz7pyf0ah88g2v505l38n0f3wg2vzdj-glibc-2.37-8/lib/libc.so:                          ASCII text
```
Most of these seem to be GNU ld scripts with a `.so` file extension detected as ASCII files. The content is something like:
```
/* GNU ld script
   Use the shared library, but some functions are only in
   the static library, so try that secondarily.  */
OUTPUT_FORMAT(elf64-x86-64)
GROUP ( /nix/store/9la894yvmmksqlapd4v16wvxpaw3rg70-glibc-2.37-8/lib/libc.so.6 /nix/store/9la894yvmmksqlapd4v16wvxpaw3rg70-glibc-2.37-8/lib/libc_nonshared.a  AS_NEEDED ( /nix/store/9la894yvmmksqlapd4v16wvxpaw3rg70-glibc-2.37-8/lib/ld-linux-x86-64.so.2 ) )
```
### Expected behavior
The `libc.so` file should be a shared object.

### Additional context

I ran into this while trying to compile a Rust project to `x86_64-unknown-linux-musl` target using `fenix`.
Try for example:
```sh
nix shell fenix#targets.x86_64-unknown-linux-musl.stable.cargo --command cargo -h
```
This gives me:
```
cargo: error while loading shared libraries: /nix/store/9la894yvmmksqlapd4v16wvxpaw3rg70-glibc-2.37-8/lib/libc.so: invalid ELF header
```
### Notify maintainers

@eelcovisser
@Ma27

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.0, NixOS, 23.11 (Tapir), 23.11.20230830.e7f38be`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.2`
 - channels(user): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/jfji1id0l3xxy8mgph757dwyngsjaamr-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253889
