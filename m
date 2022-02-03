From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bootstrap linux mixes crt1 from bootstrap libc and libc.so.6 from new libc, sometimes fails linking
Date: Thu, 03 Feb 2022 21:07:57 +0000
Message-ID: <158042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158042
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The best way to show the problem is to try to build current nixpkgs against glibc.2.35, patch:
- ~~[0001-glibc-2.33-2.35.patch.txt](https://github.com/NixOS/nixpkgs/files/7998198/0001-glibc-2.33-2.35.patch.txt)~~ 
- ~~[v2-0001-glibc-2.33-2.35.patch.txt](https://github.com/NixOS/nixpkgs/files/8052200/v2-0001-glibc-2.33-2.35.patch.txt)~~
- [v3-0001-glibc-2.33-2.35.patch.txt](https://github.com/NixOS/nixpkgs/files/8052388/v3-0001-glibc-2.33-2.35.patch.txt)



It fails to build simplest program as:

```
$ nix build -f. lv -L --max-jobs 1
expand-response-params> unpacking sources
expand-response-params> patching sources
expand-response-params> configuring
expand-response-params> no configure script, doing nothing
expand-response-params> building
expand-response-params> /nix/store/w2x0imn84ckw6y83p72rigj3h5ymmwll-binutils-2.35.2/bin/ld: /nix/store/p4s4jf7aq6v6z9iazll1aiqwb34aqxq9-bootstrap-tools/lib/crt1.o: in function `_start':
expand-response-params> /build/glibc-2.27/csu/../sysdeps/x86_64/start.S:101: undefined reference to `__libc_csu_fini'
expand-response-params> /nix/store/w2x0imn84ckw6y83p72rigj3h5ymmwll-binutils-2.35.2/bin/ld: /build/glibc-2.27/csu/../sysdeps/x86_64/start.S:102: undefined reference to `__libc_csu_init'
expand-response-params> collect2: error: ld returned 1 exit status
```

If I add a bit of debugging it becomes more clear where mismatch comes from:

```diff
--- a/pkgs/build-support/expand-response-params/default.nix
+++ b/pkgs/build-support/expand-response-params/default.nix
@@ -10,7 +10,8 @@ stdenv.mkDerivation {
     src=$PWD
   '';
   buildPhase = ''
-    NIX_CC_USE_RESPONSE_FILE=0 "$CC" -std=c99 -O3 -o "expand-response-params" expand-response-params.c
+    export NIX_DEBUG=1
+    NIX_CC_USE_RESPONSE_FILE=0 "$CC" -std=c99 -O3 -o "expand-response-params" expand-response-params.c -Wl,--verbose
   '';
   installPhase = ''
     mkdir -p $prefix/bin
```

```
$ nb --max-jobs 1 -L lv |& grep -P '(crt1|libc[.]so).*succeed'
expand-response-params> attempt to open /nix/store/i3ibpx67yncp4w4mpkf5pwvjjsd0aqln-bootstrap-tools/lib/crt1.o succeeded
expand-response-params> attempt to open /nix/store/bf7l4af8rrfy1s17af4j2az0khlp5rw0-glibc-2.35/lib/libc.so succeeded
expand-response-params> attempt to open /nix/store/bf7l4af8rrfy1s17af4j2az0khlp5rw0-glibc-2.35/lib/libc.so.6 succeeded
```

My theory is that it was not visible before because until `glibc-2.35` `crt1.o` did not change much. But upstream https://sourceware.org/git/?p=glibc.git;a=commitdiff;h=035c012e32c11e84d64905efaf55e74f704d3668 change made it visible.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158042
