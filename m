From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Sat, 26 Dec 2020 03:42:23 +0000
Message-ID: <105026.c751314757@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-751314757
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried rebasing this on top of master and it seems that https://github.com/NixOS/nixpkgs/pull/103053 broke things. In particular, python3 compilation fails during configuration:

```
configure:3900: checking whether the C compiler works
configure:3922: clang  -I/nix/store/lf8c0rdb243kb411jlnhqrswbg3hjgbx-zlib-1.2.11-dev/include -I/nix/store/yfy2yz8car0gl5csnwn8qscm4w4v2233-bzip2-1.0.6.0.1-dev/include -I/nix/store/ln6h272gip5dn6bi6i5gkigi05xc1sv4-expat-2.2.10-dev/include -I/nix/store/hnj9xpqfimvklb2ggvwdr95bp4baz5p0-xz-5.2.5-dev/include -I/nix/store/pacq1lj6056wj516a6qqhxnlkdk460l8-libffi-3.3-dev/include -L/nix/store/jyikg16rrb7ywlmyv5jmldz8nbnf5iv3-zlib-1.2.11/lib -L/nix/store/0k1xbvrzzlc4da1rqcgc58zygbrv7623-bzip2-1.0.6.0.1/lib -L/nix/store/m0msh3g8nbl168cn4cljbz8l1vc488xp-expat-2.2.10/lib -L/nix/store/9mwgwb89wk7clgjmg9ry8akkrcwi6a4h-xz-5.2.5/lib -L/nix/store/dqx5rg6c7x0zk6m7x23fs5gcvz4zi0yj-libffi-3.3/lib conftest.c   >&5
ld: warning: directory not found for option '-F/nix/store/djsyjap1phl2jww8x7g1ljfl5q1lns3m-bootstrap-tools/Library/Frameworks'
ld: warning: -sdk_version and -platform_version are not compatible, ignoring -sdk_version
ld: warning: ignoring file /nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/crt1.10.6.o, building for macOS-arm64 but attempting to link with file built for macOS-x86_64
Undefined symbols for architecture arm64:
  "start", referenced from:
     implicit entry/start for main executable
ld: symbol(s) not found for architecture arm64
clang-10: error: linker command failed with exit code 1 (use -v to see invocation)
configure:3926: $? = 1
configure:3964: result: no
configure: failed program was:
| /* confdefs.h */
| #define _GNU_SOURCE 1
| #define _NETBSD_SOURCE 1
| #define __BSD_VISIBLE 1
| #define _DARWIN_C_SOURCE 1
| #define _PYTHONFRAMEWORK ""
| /* end confdefs.h.  */
|
| int
| main ()
| {
|
|   ;
|   return 0;
| }
configure:3969: error: in `/private/tmp/nix-build-python3-minimal-3.8.6.drv-6/Python-3.8.6':
configure:3971: error: C compiler cannot create executables
```

Re-running it manually shows:

```
$ /nix/store/cdhaakw41w51f7hmhb41dqjl0nbamm8y-bootstrap-stage0-clang-wrapper-10.0.1/bin/clang -I/nix/store/lf8c0rdb243kb411jlnhqrswbg3hjgbx-zlib-1.2.11-dev/include -I/nix/store/yfy2yz8car0gl5csnwn8qscm4w4v2233-bzip2-1.0.6.0.1-dev/include -I/nix/store/ln6h272gip5dn6bi6i5gkigi05xc1sv4-expat-2.2.10-dev/include -I/nix/store/hnj9xpqfimvklb2ggvwdr95bp4baz5p0-xz-5.2.5-dev/include -I/nix/store/pacq1lj6056wj516a6qqhxnlkdk460l8-libffi-3.3-dev/include -L/nix/store/jyikg16rrb7ywlmyv5jmldz8nbnf5iv3-zlib-1.2.11/lib -L/nix/store/0k1xbvrzzlc4da1rqcgc58zygbrv7623-bzip2-1.0.6.0.1/lib -L/nix/store/m0msh3g8nbl168cn4cljbz8l1vc488xp-expat-2.2.10/lib -L/nix/store/9mwgwb89wk7clgjmg9ry8akkrcwi6a4h-xz-5.2.5/lib -L/nix/store/dqx5rg6c7x0zk6m7x23fs5gcvz4zi0yj-libffi-3.3/lib conftest.c
ld: warning: -sdk_version and -platform_version are not compatible, ignoring -sdk_version
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/libSystem.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libcache.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libcache.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libcommonCrypto.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libcommonCrypto.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libcompiler_rt.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libcompiler_rt.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libcopyfile.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libcopyfile.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libcorecrypto.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libcorecrypto.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libdispatch.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libdispatch.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libdyld.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libdyld.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libkeymgr.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libkeymgr.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/liblaunch.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/liblaunch.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libmacho.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libmacho.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libquarantine.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libquarantine.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libremovefile.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libremovefile.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_asl.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_asl.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_blocks.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_blocks.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_c.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_c.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_collections.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_collections.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_configuration.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_configuration.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_containermanager.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_containermanager.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_coreservices.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_coreservices.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_darwin.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_darwin.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_dnssd.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_dnssd.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_featureflags.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_featureflags.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_info.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_info.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_kernel.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_kernel.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_m.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_m.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_malloc.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_malloc.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_networkextension.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_networkextension.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_notify.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_notify.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_platform.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_platform.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_product_info_filter.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_product_info_filter.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_pthread.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_pthread.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_sandbox.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_sandbox.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_secinit.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_secinit.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_symptoms.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_symptoms.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_trace.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libsystem_trace.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libunwind.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libunwind.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libxpc.tbd) built for macOS
ld: warning: building for iOS, but linking in .tbd file (/nix/store/xx2p5vabkim3x70qlrpqby0hm2a783d7-libSystem-11.0.0/lib/system/libxpc.tbd) built for macOS
Undefined symbols for architecture arm64:
  "start", referenced from:
     implicit entry/start for main executable
ld: symbol(s) not found for architecture arm64
clang-10: error: linker command failed with exit code 1 (use -v to see invocation)
```

We're definitely not building for iOS here. The good news is that reverting works:

```diff
$ git diff pkgs/build-support/bintools-wrapper/default.nix
diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index ea9747b44c4..b61767a3cb6 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -255,7 +255,7 @@ stdenv.mkDerivation {

     # Ensure consistent LC_VERSION_MIN_MACOSX and remove LC_UUID.
     + optionalString stdenv.targetPlatform.isMacOS ''
-      echo "-sdk_version ${stdenv.appleSdkVersion or "10.12"} -no_uuid" >> $out/nix-support/libc-ldflags-before
+      echo "-macosx_version_min ${stdenv.minSdkVersion or "10.12"} -sdk_version ${stdenv.appleSdkVersion or "10.12"} -no_uuid" >> $out/nix-support/libc-ldflags-before
     ''

     ##
```
