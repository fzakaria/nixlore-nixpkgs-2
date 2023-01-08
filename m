From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: aarch64-linux: gcc9 -> gcc12
Date: Sun, 08 Jan 2023 13:08:59 +0000
Message-ID: <207135.c1374832651@nixpkgs.nixlore.dev>
In-Reply-To: <207135@nixpkgs.nixlore.dev>
References: <207135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207135#issuecomment-1374832651
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a once-a-decade type of change.

I don't think there is any restraint upstream from adding new support helpers there.

`libgcc_s.so.1` has to change every time there are new operations gcc wants to generate out of line. C keeps proliferating with decimal float types, int128 and so on. They all need extra operations that CPU can't do directly. I expect it to happen more in future, not less.

For example even on `x86_64` between `gcc11` and `gcc12` there are quite a few new symbols:
```
$ diff -U0 <(nm -D $(nix-build -A gcc11.cc.lib)/lib/libgcc_s.so.1 | grep -Ev '^ ' | awk '{print $3}' | sort) <(nm -D $(nix-build -A gcc12.cc.lib)/lib/libgcc_s.so.1 | grep -Ev '^ ' | awk '{print $3}' | sort)
--- /dev/fd/63  2023-01-08 13:02:39.743112302 +0000
+++ /dev/fd/62  2023-01-08 13:02:39.744112314 +0000
@@ -25,0 +26 @@
+__divhc3@@GCC_12.0.0
@@ -35,0 +37 @@
+__eqhf2@@GCC_12.0.0
@@ -37,0 +40,5 @@
+__extendhfdf2@@GCC_12.0.0
+__extendhfsf2@@GCC_12.0.0
+__extendhftf2@@GCC_12.0.0
+__extendhfxf2@@GCC_12.0.0
+__extendsfdf2@@GCC_3.0
@@ -42,0 +50 @@
+__fixhfti@@GCC_12.0.0
@@ -48,0 +57 @@
+__fixunshfti@@GCC_12.0.0
@@ -59,0 +69 @@
+__floattihf@@GCC_12.0.0
@@ -65,0 +76 @@
+__floatuntihf@@GCC_12.0.0
@@ -68,0 +80 @@
+GCC_12.0.0
@@ -90,0 +103 @@
+__mulhc3@@GCC_12.0.0
@@ -104,0 +118 @@
+__nehf2@@GCC_12.0.0
@@ -125,0 +140,3 @@
+__truncdfhf2@@GCC_12.0.0
+__truncdfsf2@@GCC_3.0
+__truncsfhf2@@GCC_12.0.0
@@ -126,0 +144 @@
+__trunctfhf2@@GCC_12.0.0
@@ -128,0 +147 @@
+__truncxfhf2@@GCC_12.0.0
```
These are to support `std::bfloat16_t` for example.
