From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk15-bootstrap: fix i686 build
Date: Fri, 23 Oct 2020 22:28:21 +0000
Message-ID: <101474.c715617005@nixpkgs.nixlore.dev>
In-Reply-To: <101474@nixpkgs.nixlore.dev>
References: <101474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101474#issuecomment-715617005
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried to build this via `pkgsi686Linux.openjdk14` but the build is failing like this:

```
=== Output from failing command(s) repeated here ===
* For target jdk_modules_java.xml__the.java.xml_batch:
* For target jdk_modules_jdk.compiler__the.jdk.compiler_batch:
* For target jdk_modules_jdk.localedata__the.jdk.localedata_batch:
* For target jdk_modules_jdk.scripting.nashorn__the.jdk.scripting.nashorn_batch:
* For target jdk_modules_jdk.security.auth__the.jdk.security.auth_batch:
IOException caught during compilation: Connection reset
* For target support_docs__javadoc_JDK_API_exec:
#
# A fatal error has been detected by the Java Runtime Environment:
#
#  SIGSEGV (0xb) at pc=0xf7505503, pid=4876, tid=6220
#
# JRE version: OpenJDK Runtime Environment (12.0.2) (build 12.0.2+0-adhoc..jdk12u-jdk-12.0.2-ga)
# Java VM: OpenJDK Server VM (12.0.2+0-adhoc..jdk12u-jdk-12.0.2-ga, mixed mode, tiered, g1 gc, linux-x86)
# Problematic frame:
# V  [libjvm.so+0x5f3503]  HeapRegion::block_size(HeapWord const*) const+0x113
#
# Core dump will be written. Default location: Core dumps may be processed with "/nix/store/f6r3yar1zx1zrll52wmf300h8k8gibk8-systemd-246/lib/systemd/systemd-coredump %P %u %g %s %t %c %h" (or dumping to /build/jdk13u-jdk-13.0.2-ga/make/core.4876)
#
   ... (rest of output omitted)

* All command lines available in /build/jdk13u-jdk-13.0.2-ga/build/linux-x86-server-release/make-support/failure-logs.
=== End of repeated output ===

No indication of failed target found.
Hint: Try searching the build log for '] Error'.
Hint: See doc/building.html#troubleshooting for assistance.

make[1]: *** [/build/jdk13u-jdk-13.0.2-ga/make/Init.gmk:312: main] Error 2
make: *** [/build/jdk13u-jdk-13.0.2-ga/make/Init.gmk:186: all] Error 2
builder for '/nix/store/k1a4cb64ym78ykx3hgm52nmlkvxdp3fw-openjdk-headless-13.0.2-ga.drv' failed with exit code 2
cannot build derivation '/nix/store/rqvl0h51v0ysgixpclz0s629dl0ycgf6-openjdk-14.0.2-ga.drv': 1 dependencies couldn't be built
error: build of '/nix/store/rqvl0h51v0ysgixpclz0s629dl0ycgf6-openjdk-14.0.2-ga.drv' failed
```
