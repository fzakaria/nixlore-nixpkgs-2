From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkexec crashes when used in FHS environment
Date: Thu, 13 Apr 2023 12:41:45 +0000
Message-ID: <205082.c1506896543@nixpkgs.nixlore.dev>
In-Reply-To: <205082@nixpkgs.nixlore.dev>
References: <205082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205082#issuecomment-1506896543
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated `nixpkgs` and I'm having this problem, now. It _might_ be related to #209870 , since it only appeared recently, after updating `nixpkgs`. But, I can't say for sure. But, `vscodium-fhs` and `vscode-fhs` fail to run anything in the `terminal` (and some of my language servers fail to start presumably for the same reason). Everything is like
```bash
$ nix --version                                     
[1]    465 segmentation fault (core dumped)  nix --version
```
My `journalctl -xe` logs look like
```logs
Apr 13 13:40:47 nixos kernel: nix[3721367]: segfault at 1d83a0 ip 00007f2acb96bee6 sp 00007ffcabf9f2a8 error 4 in libc.so.6[7f2acb95c000+159000] likely on CPU 0 (core 0, socket 0)
Apr 13 13:40:47 nixos kernel: Code: 48 03 04 25 00 00 00 00 c3 66 66 2e 0f 1f 84 00 00 00 00 00 f3 0f 1e fa 48 8b 05 7d 50 1a 00 48 8b 0d fe 4e 1a 00 64 48 8b 00 <48> 8b 00 48 8b 70 38 48 8d 96 00 01 00 00 64 48 89 11 48 8b 78 40
Apr 13 13:40:47 nixos systemd[1]: Started Process Core Dump (PID 3721368/UID 0).
░░ Subject: A start job for unit systemd-coredump@2639-3721368-0.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-coredump@2639-3721368-0.service has finished successfully.
░░ 
░░ The job identifier is 38350.
Apr 13 13:40:47 nixos systemd-coredump[3721369]: [🡕] Process 3721367 (nix) of user 1000 dumped core.
                                                 
                                                 Module /nix/store/w67kng09mdbgxbxw9167xaba7332sk7l-krb5-1.20.1/lib/libkrb5support.so.0.1 without build-id.
                                                 Module /nix/store/w67kng09mdbgxbxw9167xaba7332sk7l-krb5-1.20.1/lib/libcom_err.so.3.0 without build-id.
                                                 Module /nix/store/w67kng09mdbgxbxw9167xaba7332sk7l-krb5-1.20.1/lib/libk5crypto.so.3.1 without build-id.
                                                 Module /nix/store/w67kng09mdbgxbxw9167xaba7332sk7l-krb5-1.20.1/lib/libkrb5.so.3.3 without build-id.
                                                 Module /nix/store/by4gv37sharnf370ki60zam5s7qklqqh-bzip2-1.0.8/lib/libbz2.so.1.0.8 without build-id.
                                                 Module /nix/store/5533i5qzsxysjf38p1nlza9g9wvh09wk-xz-5.4.2/lib/liblzma.so.5.4.2 without build-id.
                                                 Module /nix/store/w67kng09mdbgxbxw9167xaba7332sk7l-krb5-1.20.1/lib/libgssapi_krb5.so.2.2 without build-id.
                                                 Module /nix/store/2ldgh1qis9p4zf8bgsdm7897gw8vv36g-zlib-1.2.13/lib/libz.so.1.2.13 without build-id.
                                                 Module /nix/store/g012c53brxmb0if3lpmkjwmxk74hjflh-gcc-12.2.0-lib/lib/libstdc++.so.6.0.30 without build-id.
                                                 Module /nix/store/5w5qpm9z3iyib615pdih6nvk9spv3jbv-gcc-12.2.0-libgcc/lib/libgcc_s.so.1 without build-id.
                                                 Module libattr.so.1 without build-id.
                                                 Module libkeyutils.so.1 without build-id.
                                                 Module libunistring.so.5 without build-id.
                                                 Module libxml2.so.2 without build-id.
                                                 Module libacl.so.1 without build-id.
                                                 Module libbrotlicommon.so.1 without build-id.
                                                 Module libaws-c-common.so.1 without build-id.
                                                 Module libaws-checksums.so.1.0.0 without build-id.
                                                 Module libaws-c-sdkutils.so.1.0.0 without build-id.
                                                 Module libaws-c-cal.so.1.0.0 without build-id.
                                                 Module libaws-c-compression.so.1.0.0 without build-id.
                                                 Module libs2n.so.1 without build-id.
                                                 Module libaws-c-io.so.1.0.0 without build-id.
                                                 Module libaws-c-http.so.1.0.0 without build-id.
                                                 Module libaws-c-auth.so.1.0.0 without build-id.
                                                 Module libaws-c-s3.so.0unstable without build-id.
                                                 Module libaws-c-event-stream.so.1.0.0 without build-id.
                                                 Module libaws-c-mqtt.so.1.0.0 without build-id.
                                                 Module libzstd.so.1 without build-id.
                                                 Module libssh2.so.1 without build-id.
                                                 Module libidn2.so.0 without build-id.
                                                 Module libnghttp2.so.14 without build-id.
                                                 Module libcpuid.so.16 without build-id.
                                                 Module libarchive.so.13 without build-id.
                                                 Module libbrotlidec.so.1 without build-id.
                                                 Module libbrotlienc.so.1 without build-id.
                                                 Module libseccomp.so.2 without build-id.
                                                 Module libaws-crt-cpp.so without build-id.
                                                 Module libaws-cpp-sdk-core.so without build-id.
                                                 Module libaws-cpp-sdk-s3.so without build-id.
                                                 Module libaws-cpp-sdk-transfer.so without build-id.
                                                 Module libboost_context.so.1.79.0 without build-id.
                                                 Module libeditline.so.1 without build-id.
                                                 Stack trace of thread 514:
                                                 #0  0x00007f2acb96bee6 __ctype_init (/nix/store/1n2l5law9g3b77hcfyp50vrhhssbrj5g-glibc-2.37-8/lib/libc.so.6 + 0x31ee6)
                                                 #1  0x00007f2acba89930 __libc_early_init (/nix/store/1n2l5law9g3b77hcfyp50vrhhssbrj5g-glibc-2.37-8/lib/libc.so.6 + 0x14f930)
                                                 #2  0x00007f2accbadf9b dl_main (ld-linux-x86-64.so.2 + 0x20f9b)
                                                 #3  0x00007f2accba9966 _dl_sysdep_start (ld-linux-x86-64.so.2 + 0x1c966)
                                                 #4  0x00007f2accbab525 _dl_start (ld-linux-x86-64.so.2 + 0x1e525)
                                                 #5  0x00007f2accbaa308 _start (ld-linux-x86-64.so.2 + 0x1d308)
                                                 ELF object binary architecture: AMD x86-64
░░ Subject: Process 3721367 (nix) dumped core
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ Documentation: man:core(5)
░░ 
░░ Process 3721367 (nix) crashed and dumped core.
░░ 
░░ This usually indicates a programming error in the crashing program and
░░ should be reported to its vendor as a bug.
Apr 13 13:40:47 nixos systemd[1]: systemd-coredump@2639-3721368-0.service: Deactivated successfully.
░░ Subject: Unit succeeded
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit systemd-coredump@2639-3721368-0.service has successfully entered the 'dead' state.
``
