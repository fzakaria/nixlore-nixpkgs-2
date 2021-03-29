From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: provide a deterministically built gcc
Date: Mon, 29 Mar 2021 23:50:00 +0000
Message-ID: <112928.c809799750@nixpkgs.nixlore.dev>
In-Reply-To: <112928@nixpkgs.nixlore.dev>
References: <112928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112928#issuecomment-809799750
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compiling twice on the same machine gets me the same result, but I still get variation between builds on two different machines. So it's not the compilation ordering.

```
@@ -7,16 +7,16 @@
 5418c6e9b16872c94077c51f8fffc6f4  /nix/store/14qcfyb4fqyl4fdd67i61vpv13dvg01g-gcc-10.2.0-man/share/man/man7/fsf-funding.7.gz
 44773935bd03199cabedce33f481d62f  /nix/store/14qcfyb4fqyl4fdd67i61vpv13dvg01g-gcc-10.2.0-man/share/man/man7/gfdl.7.gz
 08a97967837e2b817a7a090ca0fd0e3d  /nix/store/14qcfyb4fqyl4fdd67i61vpv13dvg01g-gcc-10.2.0-man/share/man/man7/gpl.7.gz
-bd773bd1f77408ccfb196e8acd340006  /nix/store/7yz83gl80araz40d3zc44hfbaz0ic86l-gcc-10.2.0/bin/cpp
-d489619d5604a50b83be582753f55425  /nix/store/7yz83gl80araz40d3zc44hfbaz0ic86l-gcc-10.2.0/bin/g++
-837dac4a06244fc591412b4cae685e16  /nix/store/7yz83gl80araz40d3zc44hfbaz0ic86l-gcc-10.2.0/bin/gcc
+d0107a50dd52b173ee136f56e6ae22be  /nix/store/7yz83gl80araz40d3zc44hfbaz0ic86l-gcc-10.2.0/bin/cpp
+f58b5911985b1955c03c60b3f09dbe9a  /nix/store/7yz83gl80araz40d3zc44hfbaz0ic86l-gcc-10.2.0/bin/g++
+e3978a69e19add0244aaaa28c11c2aa0  /nix/store/7yz83gl80araz40d3zc44hfbaz0ic86l-gcc-10.2.0/bin/gcc
 1c8c29b23933b639f29d8a60d3e8fbdd  /nix/store/7yz83gl80araz40d3zc44hfbaz0ic86l-gcc-10.2.0/bin/gcc-ar
 177b5c8570e3b2be03c35825adb0f0e4  /nix/store/7yz83gl80araz40d3zc44hfbaz0ic86l-gcc-10.2.0/bin/gcc-nm
 9192478676c7d168e09ea52f1ed2d965  /nix/store/7yz83gl80araz40d3zc44hfbaz0ic86l-gcc-10.2.0/bin/gcc-ranlib
 83aad200c7002d5b25c6f8c085b4ea75  /nix/store/7yz83gl80araz40d3zc44hfbaz0ic86l-gcc-10.2.0/bin/gcov
 bd6e8fa18ad8301c36b6273fcce60b36  /nix/store/7yz83gl80araz40d3zc44hfbaz0ic86l-gcc-10.2.0/bin/gcov-dump
 628963456c5f62b5e4d9ea5d7efb5c53  /nix/store/7yz83gl80araz40d3zc44hfbaz0ic86l-gcc-10.2.0/bin/gcov-tool
-d2963e7b1ef32db3506c125cd49f1b78  /nix/store/7yz83gl80araz40d3zc44hfbaz0ic86l-gcc-10.2.0/bin/lto-dump
+1a08464d05552d92c3864ad9e2379329  /nix/store/7yz83gl80araz40d3zc44hfbaz0ic86l-gcc-10.2.0/bin/lto-dump
 1c8c29b23933b639f29d8a60d3e8fbdd  /nix/store/7yz83gl80araz40d3zc44hfbaz0ic86l-gcc-10.2.0/bin/x86_64-unknown-linux-gnu-gcc-ar
 177b5c8570e3b2be03c35825adb0f0e4  /nix/store/7yz83gl80araz40d3zc44hfbaz0ic86l-gcc-10.2.0/bin/x86_64-unknown-linux-gnu-gcc-nm
 9192478676c7d168e09ea52f1ed2d965  /nix/store/7yz83gl80araz40d3zc44hfbaz0ic86l-gcc-10.2.0/bin/x86_64-unknown-linux-gnu-gcc-ranlib
@@ -790,12 +790,12 @@
 4049626146d982e0b4bb4ca7eb3d029e  /nix/store/7yz83gl80araz40d3zc44hfbaz0ic86l-gcc-10.2.0/include/c++/10.2.0/x86_64-unknown-linux-gnu/bits/stdtr1c++.h
 9e811aa097fbb67ab7b709f12b412f52  /nix/store/7yz83gl80araz40d3zc44hfbaz0ic86l-gcc-10.2.0/include/c++/10.2.0/x86_64-unknown-linux-gnu/bits/time_members.h
 48ec1f1f6ca7ee862cd97e01b78debfe  /nix/store/7yz83gl80araz40d3zc44hfbaz0ic86l-gcc-10.2.0/include/c++/10.2.0/x86_64-unknown-linux-gnu/ext/opt_random.h
-89d48d0c90a02a02f886457fd7324c77  /nix/store/7yz83gl80araz40d3zc44hfbaz0ic86l-gcc-10.2.0/libexec/gcc/x86_64-unknown-linux-gnu/10.2.0/cc1
-bca4f6d7507f5cb732c8c6cf1bf4eab0  /nix/store/7yz83gl80araz40d3zc44hfbaz0ic86l-gcc-10.2.0/libexec/gcc/x86_64-unknown-linux-gnu/10.2.0/cc1plus
+857ff8f9b1971032178ff63dacb38f72  /nix/store/7yz83gl80araz40d3zc44hfbaz0ic86l-gcc-10.2.0/libexec/gcc/x86_64-unknown-linux-gnu/10.2.0/cc1
+7f7ebddcdc3f96fcafc43940cdccc23e  /nix/store/7yz83gl80araz40d3zc44hfbaz0ic86l-gcc-10.2.0/libexec/gcc/x86_64-unknown-linux-gnu/10.2.0/cc1plus
 34291d97d43308d6857d7f5b5284dda1  /nix/store/7yz83gl80araz40d3zc44hfbaz0ic86l-gcc-10.2.0/libexec/gcc/x86_64-unknown-linux-gnu/10.2.0/collect2
 addb968757f44f2461cb55194dcecb08  /nix/store/7yz83gl80araz40d3zc44hfbaz0ic86l-gcc-10.2.0/libexec/gcc/x86_64-unknown-linux-gnu/10.2.0/liblto_plugin.la
 f41f309dc0e87b71e8404280d4c1b917  /nix/store/7yz83gl80araz40d3zc44hfbaz0ic86l-gcc-10.2.0/libexec/gcc/x86_64-unknown-linux-gnu/10.2.0/liblto_plugin.so.0.0.0
-4a256e609c07774dcd5c0adde731dc19  /nix/store/7yz83gl80araz40d3zc44hfbaz0ic86l-gcc-10.2.0/libexec/gcc/x86_64-unknown-linux-gnu/10.2.0/lto1
+08461888e2b4b96df4ec8c89c23a23ea  /nix/store/7yz83gl80araz40d3zc44hfbaz0ic86l-gcc-10.2.0/libexec/gcc/x86_64-unknown-linux-gnu/10.2.0/lto1
 f64bbbf8281863028861298a19d4c65e  /nix/store/7yz83gl80araz40d3zc44hfbaz0ic86l-gcc-10.2.0/libexec/gcc/x86_64-unknown-linux-gnu/10.2.0/lto-wrapper
 d504c1030ebf4a192adf95209a53c5f4  /nix/store/7yz83gl80araz40d3zc44hfbaz0ic86l-gcc-10.2.0/libexec/gcc/x86_64-unknown-linux-gnu/10.2.0/plugin/gengtype
 b425a30eb59e4ab0e653d03208464a82  /nix/store/7yz83gl80araz40d3zc44hfbaz0ic86l-gcc-10.2.0/lib/gcc/x86_64-unknown-linux-gnu/10.2.0/crtbegin.o
```
