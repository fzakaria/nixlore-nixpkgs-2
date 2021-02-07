From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Sun, 07 Feb 2021 20:41:59 +0000
Message-ID: <105026.c774757005@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-774757005
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also noticed that Nix targets `apple-a7` (released in 2013, the first aarch64 SoC from Apple), while Apple targets `vortex`, `+v8.3a` and a whole bunch of extensions.

Turns out `nss` doesn't compile precisely because of the ancient target.

* https://github.com/nss-dev/nss/blob/NSS_3_60_RTM/lib/freebl/sha1-armv8.c#L7
```c
#ifndef __ARM_FEATURE_CRYPTO
#error "Compiler option is invalid"
#endif
```
Comparing Apple and Nix defines:
```
$ diff -rup <(/usr/bin/clang -dM -E - < /dev/null | sort | fgrep -i crypto) <(/Users/ivan/.nix-profile/bin/clang -dM -E - < /dev/null | sort | fgrep -i crypto)
--- /dev/fd/63	2021-02-07 12:37:46.000000000 -0800
+++ /dev/fd/62	2021-02-07 12:37:46.000000000 -0800
@@ -1 +0,0 @@
-#define __ARM_FEATURE_CRYPTO 1
```
The following extra flags seem to have minimal difference between Apple's Clang and Nix:
```
-march=armv8.3-a+crypto+sha2+aes+crc+fp16+lse+simd+ras+rdm+rcpc -mcpu=apple-a13
```
