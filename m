From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qemu: 5.1.0 -> 5.2.0
Date: Wed, 16 Dec 2020 00:19:43 +0000
Message-ID: <106988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106988
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Noticed a recent bump to QEMU version.
https://wiki.qemu.org/ChangeLog/5.2

NOTE: build system changed: https://wiki.qemu.org/ChangeLog/5.2#Build_Information

I wasn't sure if some of these options were supposed to be enabled by default, so I included the list here.

Options we have/haven't enabled (default build)
```
                   Install prefix: /nix/store/my667bibrijv2dmagcs517b6w967yi0m-qemu-5.2.0
                   BIOS directory: share/qemu
                    firmware path: /nix/store/my667bibrijv2dmagcs517b6w967yi0m-qemu-5.2.0/share/qemu-firmware
                 binary directory: bin
                library directory: lib
                 module directory: lib/qemu
                libexec directory: libexec
                include directory: include
                 config directory: /etc
            local state directory: /var
                 Manual directory: share/man
                    Doc directory: /nix/store/my667bibrijv2dmagcs517b6w967yi0m-qemu-5.2.0/share/doc/qemu
                  Build directory: /build/qemu-5.2.0/build
                      Source path: /build/qemu-5.2.0
                       GIT binary: git
                   GIT submodules: 
                       C compiler: gcc
                  Host C compiler: gcc
                     C++ compiler: g++
                          ARFLAGS: rv
                           CFLAGS: -O2 -g
                         CXXFLAGS: -O2 -g
                      QEMU_CFLAGS: -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -m64 -mcx16 -D_GNU_SOURCE -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -Wstrict-prototypes -Wredundant-decls -Wundef -Wwrite-strings -Wmissing-prototypes -fno-strict-aliasing -fno-common -fwrapv  -Wold-style-declaration -Wold-style-definition -Wtype-limits -Wformat-security -Wformat-y2k -Winit-self -Wignored-qualifiers -Wempty-body -Wnested-externs -Wendif-labels -Wexpansion-to-defined -Wno-missing-include-dirs -Wno-shift-negative-value -Wno-psabi -fstack-protector-strong
                     QEMU_LDFLAGS: -Wl,--warn-common -Wl,-z,relro -Wl,-z,now -m64  -fstack-protector-strong
                             make: make
                           python: /nix/store/jdp800qwb3v330ggl6iq722ww96q2444-python3-3.8.6/bin/python3 (version: 3.8)
                     sphinx-build: YES
                      genisoimage: 
                    slirp support: internal
                             smbd: "/usr/sbin/smbd"
                   module support: NO
                         host CPU: x86_64
                  host endianness: little
                      target list: aarch64-softmmu alpha-softmmu arm-softmmu avr-softmmu cris-softmmu hppa-softmmu i386-softmmu m68k-softmmu microblaze-softmmu microblazeel-softmmu mips-softmmu mips64-softmmu mips64el-softmmu mipsel-softmmu moxie-softmmu nios2-softmmu or1k-softmmu ppc-softmmu ppc64-softmmu riscv32-softmmu riscv64-softmmu rx-softmmu s390x-softmmu sh4-softmmu sh4eb-softmmu sparc-softmmu sparc64-softmmu tricore-softmmu x86_64-softmmu xtensa-softmmu xtensaeb-softmmu aarch64-linux-user aarch64_be-linux-user alpha-linux-user arm-linux-user armeb-linux-user cris-linux-user hppa-linux-user i386-linux-user m68k-linux-user microblaze-linux-user microblazeel-linux-user mips-linux-user mips64-linux-user mips64el-linux-user mipsel-linux-user mipsn32-linux-user mipsn32el-linux-user nios2-linux-user or1k-linux-user ppc-linux-user ppc64-linux-user ppc64le-linux-user riscv32-linux-user riscv64-linux-user s390x-linux-user sh4-linux-user sh4eb-linux-user sparc-linux-user sparc32plus-linux-user sparc64-linux-user x86_64-linux-user xtensa-linux-user xtensaeb-linux-user
                    gprof enabled: NO
                   sparse enabled: NO
                   strip binaries: YES
                         profiler: NO
                     static build: NO
                      SDL support: YES
                SDL image support: YES
                      GTK support: YES
                   GTK GL support: YES
                           pixman: YES
                      VTE support: YES
                     TLS priority: "NORMAL"
                   GNUTLS support: YES
                        libgcrypt: NO
                           nettle: YES
                              XTS: YES
                         libtasn1: NO
                              PAM: NO
                    iconv support: YES
                   curses support: YES
                    virgl support: YES
                     curl support: YES
                  mingw32 support: NO
                    Audio drivers: alsa pa sdl
             Block whitelist (rw): 
             Block whitelist (ro): 
                   VirtFS support: YES
            build virtiofs daemon: YES
                Multipath support: NO
                      VNC support: YES
                 VNC SASL support: NO
                 VNC JPEG support: YES
                  VNC PNG support: YES
                      xen support: NO
                   brlapi support: NO
                    Documentation: YES
                              PIE: YES
                      vde support: YES
                   netmap support: NO
                Linux AIO support: YES
           Linux io_uring support: NO
               ATTR/XATTR support: YES
                    Install blobs: YES
                      KVM support: YES
                      HAX support: NO
                      HVF support: NO
                     WHPX support: NO
                      TCG support: YES
                TCG debug enabled: NO
                  TCG interpreter: NO
              malloc trim support: YES
                     RDMA support: NO
                   PVRDMA support: NO
                      fdt support: internal
                       membarrier: NO
                   preadv support: YES
                        fdatasync: YES
                          madvise: YES
                    posix_madvise: YES
                   posix_memalign: YES
                libcap-ng support: YES
             vhost-kernel support: YES
                vhost-net support: YES
             vhost-crypto support: YES
               vhost-scsi support: YES
              vhost-vsock support: YES
               vhost-user support: YES
    vhost-user-blk server support: YES
            vhost-user-fs support: YES
               vhost-vdpa support: YES
                   Trace backends: log
                    spice support: YES
                      rbd support: NO
                   xfsctl support: NO
                smartcard support: YES
                      U2F support: NO
                           libusb: YES
                    usb net redir: YES
                   OpenGL support: YES
                   OpenGL dmabufs: YES
                 libiscsi support: NO
                   libnfs support: NO
                build guest agent: YES
                  seccomp support: YES
                coroutine backend: ucontext
                   coroutine pool: YES
                debug stack usage: NO
                  mutex debugging: NO
                     crypto afalg: NO
                GlusterFS support: NO
                             gcov: NO
                      TPM support: YES
                   libssh support: NO
                    QOM debugging: YES
             Live block migration: YES
                      lzo support: YES
                   snappy support: YES
                    bzip2 support: YES
                    lzfse support: NO
                     zstd support: NO
                NUMA host support: YES
                          libxml2: NO
                 memory allocator: system
                avx2 optimization: YES
             avx512f optimization: NO
              replication support: YES
                    bochs support: YES
                    cloop support: YES
                      dmg support: YES
                  qcow v1 support: YES
                      vdi support: YES
                    vvfat support: YES
                      qed support: YES
                parallels support: YES
                 sheepdog support: NO
                         capstone: internal
                  libpmem support: NO
                libdaxctl support: NO
                          libudev: YES
                  default devices: YES
                   plugin support: NO
                  fuzzing support: NO
                 thread sanitizer: NO
                         rng-none: NO
                    Linux keyring: YES
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/106988
base-commit: da25268ca2c9d7ace59c432a9ba35995f8069f89
