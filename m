From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: android-tools: adb: failed to check server version: protocol fault
Date: Sun, 03 Sep 2023 10:43:04 +0000
Message-ID: <253093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253093
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`adb devices` command is crashing on following error:
```
$ adb devices
adb: failed to check server version: protocol fault (status 53 53 48 2d?!)
```### Steps To Reproduce
Steps to reproduce the behavior:

1. Enable following configuration in your system configuration:
```
  # Android
  programs.adb.enable = true;
  users.users.<USERNAME>.extraGroups = ["adbusers"];
```
2. Reboot computer

3. Run `adb devices` command in terminal
```
$ adb devices
adb: failed to check server version: protocol fault (status 53 53 48 2d?!)
```
### Expected behavior
I expect `adb` to successfully print list of my Android devices.

### Additional context
```
$ ldd $(readlink $(which adb))
	linux-vdso.so.1 (0x00007ffcaab6b000)
	libprotobuf.so.32 => /nix/store/rkqghw7cc27qxf6iiqgg95rlzvf22s05-protobuf-3.21.12/lib/libprotobuf.so.32 (0x00007f17d6200000)
	libz.so.1 => /nix/store/69jpyha5zbll6ppqzhbihhp51lac1hrp-zlib-1.2.13/lib/libz.so.1 (0x00007f17d6622000)
	libpthread.so.0 => /nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib/libpthread.so.0 (0x00007f17d661d000)
	libbrotlicommon.so.1 => /nix/store/2av8x1ipwfm5n8nrx1i18bygza6v8b6g-brotli-1.0.9-lib/lib/libbrotlicommon.so.1 (0x00007f17d65fa000)
	libbrotlidec.so.1 => /nix/store/2av8x1ipwfm5n8nrx1i18bygza6v8b6g-brotli-1.0.9-lib/lib/libbrotlidec.so.1 (0x00007f17d65ea000)
	libbrotlienc.so.1 => /nix/store/2av8x1ipwfm5n8nrx1i18bygza6v8b6g-brotli-1.0.9-lib/lib/libbrotlienc.so.1 (0x00007f17d654b000)
	liblz4.so.1 => /nix/store/fdcvffhq0l302r41xvs1idxi4bpria5j-lz4-1.9.4/lib/liblz4.so.1 (0x00007f17d6512000)
	libusb-1.0.so.0 => /nix/store/igjn1jlnf82facxjgvc06if1mllra29h-libusb-1.0.26/lib/libusb-1.0.so.0 (0x00007f17d64f4000)
	libzstd.so.1 => /nix/store/jwvvq9nyfrjvj10pl533my6d3gpn9nq0-zstd-1.5.5/lib/libzstd.so.1 (0x00007f17d6133000)
	libstdc++.so.6 => /nix/store/843dqq10jdkalr2yazaz6drx334visrb-gcc-12.2.0-lib/lib/libstdc++.so.6 (0x00007f17d5e00000)
	libm.so.6 => /nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib/libm.so.6 (0x00007f17d6053000)
	libgcc_s.so.1 => /nix/store/843dqq10jdkalr2yazaz6drx334visrb-gcc-12.2.0-lib/lib/libgcc_s.so.1 (0x00007f17d6032000)
	libc.so.6 => /nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib/libc.so.6 (0x00007f17d5c1a000)
	/nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib/ld-linux-x86-64.so.2 => /nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib64/ld-linux-x86-64.so.2 (0x00007f17d6643000)
	libudev.so.1 => /nix/store/m2arm589159w6z3pk89p88damciyzwqv-systemd-minimal-253.6/lib/libudev.so.1 (0x00007f17d5bdc000)
	libatomic.so.1 => /nix/store/843dqq10jdkalr2yazaz6drx334visrb-gcc-12.2.0-lib/lib/libatomic.so.1 (0x00007f17d6027000)
	libcap.so.2 => /nix/store/pc72sd5hazqgichmy0fhzq85z5l5hj5q-libcap-2.68-lib/lib/libcap.so.2 (0x00007f17d5bd0000)
```
```
$ strace adb devices

execve("/run/current-system/sw/bin/adb", ["adb", "devices"], 0x7ffefd12a328 /* 86 vars */) = 0
brk(NULL)                               = 0x878000
arch_prctl(0x3001 /* ARCH_??? */, 0x7fffa5af0620) = -1 EINVAL (Invalid argument)
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fbf8ec0f000
access("/etc/ld-nix.so.preload", R_OK)  = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/rkqghw7cc27qxf6iiqgg95rlzvf22s05-protobuf-3.21.12/lib/glibc-hwcaps/x86-64-v3/libprotobuf.so.32", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/rkqghw7cc27qxf6iiqgg95rlzvf22s05-protobuf-3.21.12/lib/glibc-hwcaps/x86-64-v3", 0x7fffa5aef850, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/rkqghw7cc27qxf6iiqgg95rlzvf22s05-protobuf-3.21.12/lib/glibc-hwcaps/x86-64-v2/libprotobuf.so.32", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/rkqghw7cc27qxf6iiqgg95rlzvf22s05-protobuf-3.21.12/lib/glibc-hwcaps/x86-64-v2", 0x7fffa5aef850, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/rkqghw7cc27qxf6iiqgg95rlzvf22s05-protobuf-3.21.12/lib/libprotobuf.so.32", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
newfstatat(3, "", {st_mode=S_IFREG|0555, st_size=3857688, ...}, AT_EMPTY_PATH) = 0
mmap(NULL, 3042872, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fbf8e800000
mmap(0x7fbf8e8cc000, 1687552, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xcc000) = 0x7fbf8e8cc000
mmap(0x7fbf8ea68000, 462848, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x268000) = 0x7fbf8ea68000
mmap(0x7fbf8ead9000, 57344, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2d9000) = 0x7fbf8ead9000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/rkqghw7cc27qxf6iiqgg95rlzvf22s05-protobuf-3.21.12/lib/libz.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/69jpyha5zbll6ppqzhbihhp51lac1hrp-zlib-1.2.13/lib/glibc-hwcaps/x86-64-v3/libz.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/69jpyha5zbll6ppqzhbihhp51lac1hrp-zlib-1.2.13/lib/glibc-hwcaps/x86-64-v3", 0x7fffa5aef830, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/69jpyha5zbll6ppqzhbihhp51lac1hrp-zlib-1.2.13/lib/glibc-hwcaps/x86-64-v2/libz.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/69jpyha5zbll6ppqzhbihhp51lac1hrp-zlib-1.2.13/lib/glibc-hwcaps/x86-64-v2", 0x7fffa5aef830, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/69jpyha5zbll6ppqzhbihhp51lac1hrp-zlib-1.2.13/lib/libz.so.1", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
newfstatat(3, "", {st_mode=S_IFREG|0555, st_size=128992, ...}, AT_EMPTY_PATH) = 0
mmap(NULL, 122896, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fbf8ebf0000
mmap(0x7fbf8ebf3000, 77824, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x3000) = 0x7fbf8ebf3000
mmap(0x7fbf8ec06000, 28672, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x16000) = 0x7fbf8ec06000
mmap(0x7fbf8ec0d000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1c000) = 0x7fbf8ec0d000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/rkqghw7cc27qxf6iiqgg95rlzvf22s05-protobuf-3.21.12/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/69jpyha5zbll6ppqzhbihhp51lac1hrp-zlib-1.2.13/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2av8x1ipwfm5n8nrx1i18bygza6v8b6g-brotli-1.0.9-lib/lib/glibc-hwcaps/x86-64-v3/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/2av8x1ipwfm5n8nrx1i18bygza6v8b6g-brotli-1.0.9-lib/lib/glibc-hwcaps/x86-64-v3", 0x7fffa5aef810, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2av8x1ipwfm5n8nrx1i18bygza6v8b6g-brotli-1.0.9-lib/lib/glibc-hwcaps/x86-64-v2/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/2av8x1ipwfm5n8nrx1i18bygza6v8b6g-brotli-1.0.9-lib/lib/glibc-hwcaps/x86-64-v2", 0x7fffa5aef810, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2av8x1ipwfm5n8nrx1i18bygza6v8b6g-brotli-1.0.9-lib/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/2av8x1ipwfm5n8nrx1i18bygza6v8b6g-brotli-1.0.9-lib/lib", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
openat(AT_FDCWD, "/nix/store/fdcvffhq0l302r41xvs1idxi4bpria5j-lz4-1.9.4/lib/glibc-hwcaps/x86-64-v3/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/fdcvffhq0l302r41xvs1idxi4bpria5j-lz4-1.9.4/lib/glibc-hwcaps/x86-64-v3", 0x7fffa5aef810, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/fdcvffhq0l302r41xvs1idxi4bpria5j-lz4-1.9.4/lib/glibc-hwcaps/x86-64-v2/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/fdcvffhq0l302r41xvs1idxi4bpria5j-lz4-1.9.4/lib/glibc-hwcaps/x86-64-v2", 0x7fffa5aef810, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/fdcvffhq0l302r41xvs1idxi4bpria5j-lz4-1.9.4/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/fdcvffhq0l302r41xvs1idxi4bpria5j-lz4-1.9.4/lib", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
openat(AT_FDCWD, "/nix/store/jwvvq9nyfrjvj10pl533my6d3gpn9nq0-zstd-1.5.5/lib/glibc-hwcaps/x86-64-v3/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/jwvvq9nyfrjvj10pl533my6d3gpn9nq0-zstd-1.5.5/lib/glibc-hwcaps/x86-64-v3", 0x7fffa5aef810, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/jwvvq9nyfrjvj10pl533my6d3gpn9nq0-zstd-1.5.5/lib/glibc-hwcaps/x86-64-v2/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/jwvvq9nyfrjvj10pl533my6d3gpn9nq0-zstd-1.5.5/lib/glibc-hwcaps/x86-64-v2", 0x7fffa5aef810, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/jwvvq9nyfrjvj10pl533my6d3gpn9nq0-zstd-1.5.5/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/jwvvq9nyfrjvj10pl533my6d3gpn9nq0-zstd-1.5.5/lib", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
openat(AT_FDCWD, "/nix/store/igjn1jlnf82facxjgvc06if1mllra29h-libusb-1.0.26/lib/glibc-hwcaps/x86-64-v3/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/igjn1jlnf82facxjgvc06if1mllra29h-libusb-1.0.26/lib/glibc-hwcaps/x86-64-v3", 0x7fffa5aef810, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/igjn1jlnf82facxjgvc06if1mllra29h-libusb-1.0.26/lib/glibc-hwcaps/x86-64-v2/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/igjn1jlnf82facxjgvc06if1mllra29h-libusb-1.0.26/lib/glibc-hwcaps/x86-64-v2", 0x7fffa5aef810, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/igjn1jlnf82facxjgvc06if1mllra29h-libusb-1.0.26/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/igjn1jlnf82facxjgvc06if1mllra29h-libusb-1.0.26/lib", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
openat(AT_FDCWD, "/nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib/glibc-hwcaps/x86-64-v3/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib/glibc-hwcaps/x86-64-v3", 0x7fffa5aef810, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib/glibc-hwcaps/x86-64-v2/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib/glibc-hwcaps/x86-64-v2", 0x7fffa5aef810, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
newfstatat(3, "", {st_mode=S_IFREG|0555, st_size=16536, ...}, AT_EMPTY_PATH) = 0
mmap(NULL, 16400, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fbf8ebeb000
mmap(0x7fbf8ebec000, 4096, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1000) = 0x7fbf8ebec000
mmap(0x7fbf8ebed000, 4096, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7fbf8ebed000
mmap(0x7fbf8ebee000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7fbf8ebee000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/rkqghw7cc27qxf6iiqgg95rlzvf22s05-protobuf-3.21.12/lib/libbrotlicommon.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/69jpyha5zbll6ppqzhbihhp51lac1hrp-zlib-1.2.13/lib/libbrotlicommon.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2av8x1ipwfm5n8nrx1i18bygza6v8b6g-brotli-1.0.9-lib/lib/libbrotlicommon.so.1", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
newfstatat(3, "", {st_mode=S_IFREG|0555, st_size=142960, ...}, AT_EMPTY_PATH) = 0
mmap(NULL, 139280, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fbf8ebc8000
mmap(0x7fbf8ebc9000, 4096, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1000) = 0x7fbf8ebc9000
mmap(0x7fbf8ebca000, 126976, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7fbf8ebca000
mmap(0x7fbf8ebe9000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x21000) = 0x7fbf8ebe9000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/rkqghw7cc27qxf6iiqgg95rlzvf22s05-protobuf-3.21.12/lib/libbrotlidec.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/69jpyha5zbll6ppqzhbihhp51lac1hrp-zlib-1.2.13/lib/libbrotlidec.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2av8x1ipwfm5n8nrx1i18bygza6v8b6g-brotli-1.0.9-lib/lib/libbrotlidec.so.1", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
newfstatat(3, "", {st_mode=S_IFREG|0555, st_size=55096, ...}, AT_EMPTY_PATH) = 0
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fbf8ebc6000
mmap(NULL, 53264, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fbf8ebb8000
mmap(0x7fbf8ebb9000, 32768, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1000) = 0x7fbf8ebb9000
mmap(0x7fbf8ebc1000, 12288, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x9000) = 0x7fbf8ebc1000
mmap(0x7fbf8ebc4000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xb000) = 0x7fbf8ebc4000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/rkqghw7cc27qxf6iiqgg95rlzvf22s05-protobuf-3.21.12/lib/libbrotlienc.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/69jpyha5zbll6ppqzhbihhp51lac1hrp-zlib-1.2.13/lib/libbrotlienc.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2av8x1ipwfm5n8nrx1i18bygza6v8b6g-brotli-1.0.9-lib/lib/libbrotlienc.so.1", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
newfstatat(3, "", {st_mode=S_IFREG|0555, st_size=655632, ...}, AT_EMPTY_PATH) = 0
mmap(NULL, 647184, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fbf8eb19000
mmap(0x7fbf8eb1a000, 303104, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1000) = 0x7fbf8eb1a000
mmap(0x7fbf8eb64000, 335872, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x4b000) = 0x7fbf8eb64000
mmap(0x7fbf8ebb6000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x9c000) = 0x7fbf8ebb6000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/rkqghw7cc27qxf6iiqgg95rlzvf22s05-protobuf-3.21.12/lib/liblz4.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/69jpyha5zbll6ppqzhbihhp51lac1hrp-zlib-1.2.13/lib/liblz4.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2av8x1ipwfm5n8nrx1i18bygza6v8b6g-brotli-1.0.9-lib/lib/liblz4.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/fdcvffhq0l302r41xvs1idxi4bpria5j-lz4-1.9.4/lib/liblz4.so.1", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
newfstatat(3, "", {st_mode=S_IFREG|0555, st_size=236112, ...}, AT_EMPTY_PATH) = 0
mmap(NULL, 229392, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fbf8e7c7000
mmap(0x7fbf8e7ca000, 200704, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x3000) = 0x7fbf8e7ca000
mmap(0x7fbf8e7fb000, 12288, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x34000) = 0x7fbf8e7fb000
mmap(0x7fbf8e7fe000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x36000) = 0x7fbf8e7fe000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/rkqghw7cc27qxf6iiqgg95rlzvf22s05-protobuf-3.21.12/lib/libusb-1.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/69jpyha5zbll6ppqzhbihhp51lac1hrp-zlib-1.2.13/lib/libusb-1.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2av8x1ipwfm5n8nrx1i18bygza6v8b6g-brotli-1.0.9-lib/lib/libusb-1.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/fdcvffhq0l302r41xvs1idxi4bpria5j-lz4-1.9.4/lib/libusb-1.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/jwvvq9nyfrjvj10pl533my6d3gpn9nq0-zstd-1.5.5/lib/libusb-1.0.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/igjn1jlnf82facxjgvc06if1mllra29h-libusb-1.0.26/lib/libusb-1.0.so.0", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
newfstatat(3, "", {st_mode=S_IFREG|0555, st_size=143256, ...}, AT_EMPTY_PATH) = 0
mmap(NULL, 119152, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fbf8eafb000
mmap(0x7fbf8eb00000, 61440, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x5000) = 0x7fbf8eb00000
mmap(0x7fbf8eb0f000, 32768, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x14000) = 0x7fbf8eb0f000
mmap(0x7fbf8eb17000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1c000) = 0x7fbf8eb17000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/rkqghw7cc27qxf6iiqgg95rlzvf22s05-protobuf-3.21.12/lib/libzstd.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/69jpyha5zbll6ppqzhbihhp51lac1hrp-zlib-1.2.13/lib/libzstd.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2av8x1ipwfm5n8nrx1i18bygza6v8b6g-brotli-1.0.9-lib/lib/libzstd.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/fdcvffhq0l302r41xvs1idxi4bpria5j-lz4-1.9.4/lib/libzstd.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/jwvvq9nyfrjvj10pl533my6d3gpn9nq0-zstd-1.5.5/lib/libzstd.so.1", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
newfstatat(3, "", {st_mode=S_IFREG|0555, st_size=871880, ...}, AT_EMPTY_PATH) = 0
mmap(NULL, 835648, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fbf8e6fa000
mmap(0x7fbf8e703000, 733184, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x9000) = 0x7fbf8e703000
mmap(0x7fbf8e7b6000, 61440, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xbc000) = 0x7fbf8e7b6000
mmap(0x7fbf8e7c5000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xcb000) = 0x7fbf8e7c5000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/rkqghw7cc27qxf6iiqgg95rlzvf22s05-protobuf-3.21.12/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/69jpyha5zbll6ppqzhbihhp51lac1hrp-zlib-1.2.13/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2av8x1ipwfm5n8nrx1i18bygza6v8b6g-brotli-1.0.9-lib/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/fdcvffhq0l302r41xvs1idxi4bpria5j-lz4-1.9.4/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/jwvvq9nyfrjvj10pl533my6d3gpn9nq0-zstd-1.5.5/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/igjn1jlnf82facxjgvc06if1mllra29h-libusb-1.0.26/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/843dqq10jdkalr2yazaz6drx334visrb-gcc-12.2.0-lib/lib/glibc-hwcaps/x86-64-v3/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/843dqq10jdkalr2yazaz6drx334visrb-gcc-12.2.0-lib/lib/glibc-hwcaps/x86-64-v3", 0x7fffa5aef730, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/843dqq10jdkalr2yazaz6drx334visrb-gcc-12.2.0-lib/lib/glibc-hwcaps/x86-64-v2/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/843dqq10jdkalr2yazaz6drx334visrb-gcc-12.2.0-lib/lib/glibc-hwcaps/x86-64-v2", 0x7fffa5aef730, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/843dqq10jdkalr2yazaz6drx334visrb-gcc-12.2.0-lib/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
newfstatat(3, "", {st_mode=S_IFREG|0555, st_size=2830920, ...}, AT_EMPTY_PATH) = 0
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fbf8eaf9000
mmap(NULL, 2250752, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fbf8e400000
mmap(0x7fbf8e4a1000, 1069056, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xa1000) = 0x7fbf8e4a1000
mmap(0x7fbf8e5a6000, 454656, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1a6000) = 0x7fbf8e5a6000
mmap(0x7fbf8e615000, 57344, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x215000) = 0x7fbf8e615000
mmap(0x7fbf8e623000, 10240, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7fbf8e623000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/rkqghw7cc27qxf6iiqgg95rlzvf22s05-protobuf-3.21.12/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/69jpyha5zbll6ppqzhbihhp51lac1hrp-zlib-1.2.13/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2av8x1ipwfm5n8nrx1i18bygza6v8b6g-brotli-1.0.9-lib/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/fdcvffhq0l302r41xvs1idxi4bpria5j-lz4-1.9.4/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/jwvvq9nyfrjvj10pl533my6d3gpn9nq0-zstd-1.5.5/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/igjn1jlnf82facxjgvc06if1mllra29h-libusb-1.0.26/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
newfstatat(3, "", {st_mode=S_IFREG|0555, st_size=998104, ...}, AT_EMPTY_PATH) = 0
mmap(NULL, 913432, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fbf8e320000
mmap(0x7fbf8e32e000, 475136, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xe000) = 0x7fbf8e32e000
mmap(0x7fbf8e3a2000, 376832, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x82000) = 0x7fbf8e3a2000
mmap(0x7fbf8e3fe000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xde000) = 0x7fbf8e3fe000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/rkqghw7cc27qxf6iiqgg95rlzvf22s05-protobuf-3.21.12/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/69jpyha5zbll6ppqzhbihhp51lac1hrp-zlib-1.2.13/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2av8x1ipwfm5n8nrx1i18bygza6v8b6g-brotli-1.0.9-lib/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/fdcvffhq0l302r41xvs1idxi4bpria5j-lz4-1.9.4/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/jwvvq9nyfrjvj10pl533my6d3gpn9nq0-zstd-1.5.5/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/igjn1jlnf82facxjgvc06if1mllra29h-libusb-1.0.26/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/843dqq10jdkalr2yazaz6drx334visrb-gcc-12.2.0-lib/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
newfstatat(3, "", {st_mode=S_IFREG|0444, st_size=141864, ...}, AT_EMPTY_PATH) = 0
mmap(NULL, 131400, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fbf8e6d9000
mmap(0x7fbf8e6dd000, 94208, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x4000) = 0x7fbf8e6dd000
mmap(0x7fbf8e6f4000, 16384, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1b000) = 0x7fbf8e6f4000
mmap(0x7fbf8e6f8000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1e000) = 0x7fbf8e6f8000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/rkqghw7cc27qxf6iiqgg95rlzvf22s05-protobuf-3.21.12/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/69jpyha5zbll6ppqzhbihhp51lac1hrp-zlib-1.2.13/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2av8x1ipwfm5n8nrx1i18bygza6v8b6g-brotli-1.0.9-lib/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/fdcvffhq0l302r41xvs1idxi4bpria5j-lz4-1.9.4/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/jwvvq9nyfrjvj10pl533my6d3gpn9nq0-zstd-1.5.5/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/igjn1jlnf82facxjgvc06if1mllra29h-libusb-1.0.26/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\220<\2\0\0\0\0\0"..., 832) = 832
pread64(3, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 784, 64) = 784
newfstatat(3, "", {st_mode=S_IFREG|0555, st_size=2252696, ...}, AT_EMPTY_PATH) = 0
pread64(3, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 784, 64) = 784
mmap(NULL, 1990000, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fbf8e13a000
mmap(0x7fbf8e15c000, 1413120, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x22000) = 0x7fbf8e15c000
mmap(0x7fbf8e2b5000, 360448, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x17b000) = 0x7fbf8e2b5000
mmap(0x7fbf8e30d000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1d3000) = 0x7fbf8e30d000
mmap(0x7fbf8e313000, 52592, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7fbf8e313000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/m2arm589159w6z3pk89p88damciyzwqv-systemd-minimal-253.6/lib/glibc-hwcaps/x86-64-v3/libudev.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/m2arm589159w6z3pk89p88damciyzwqv-systemd-minimal-253.6/lib/glibc-hwcaps/x86-64-v3", 0x7fffa5aef690, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/m2arm589159w6z3pk89p88damciyzwqv-systemd-minimal-253.6/lib/glibc-hwcaps/x86-64-v2/libudev.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/m2arm589159w6z3pk89p88damciyzwqv-systemd-minimal-253.6/lib/glibc-hwcaps/x86-64-v2", 0x7fffa5aef690, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/m2arm589159w6z3pk89p88damciyzwqv-systemd-minimal-253.6/lib/libudev.so.1", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
newfstatat(3, "", {st_mode=S_IFREG|0555, st_size=297208, ...}, AT_EMPTY_PATH) = 0
mmap(NULL, 252176, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fbf8e69b000
mmap(0x7fbf8e6a1000, 159744, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x6000) = 0x7fbf8e6a1000
mmap(0x7fbf8e6c8000, 61440, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2d000) = 0x7fbf8e6c8000
mmap(0x7fbf8e6d7000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x3c000) = 0x7fbf8e6d7000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/m2arm589159w6z3pk89p88damciyzwqv-systemd-minimal-253.6/lib/libatomic.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib/libatomic.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/843dqq10jdkalr2yazaz6drx334visrb-gcc-12.2.0-lib/lib/libatomic.so.1", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\0\0\0\0\0\0\0"..., 832) = 832
newfstatat(3, "", {st_mode=S_IFREG|0555, st_size=47528, ...}, AT_EMPTY_PATH) = 0
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fbf8eaf7000
mmap(NULL, 41032, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fbf8eaec000
mmap(0x7fbf8eaef000, 12288, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x3000) = 0x7fbf8eaef000
mmap(0x7fbf8eaf2000, 8192, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x6000) = 0x7fbf8eaf2000
mmap(0x7fbf8eaf4000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x7000) = 0x7fbf8eaf4000
mmap(0x7fbf8eaf6000, 72, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7fbf8eaf6000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/pc72sd5hazqgichmy0fhzq85z5l5hj5q-libcap-2.68-lib/lib/glibc-hwcaps/x86-64-v3/libcap.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/pc72sd5hazqgichmy0fhzq85z5l5hj5q-libcap-2.68-lib/lib/glibc-hwcaps/x86-64-v3", 0x7fffa5aef650, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/pc72sd5hazqgichmy0fhzq85z5l5hj5q-libcap-2.68-lib/lib/glibc-hwcaps/x86-64-v2/libcap.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/pc72sd5hazqgichmy0fhzq85z5l5hj5q-libcap-2.68-lib/lib/glibc-hwcaps/x86-64-v2", 0x7fffa5aef650, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/pc72sd5hazqgichmy0fhzq85z5l5hj5q-libcap-2.68-lib/lib/libcap.so.2", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\200t\0\0\0\0\0\0"..., 832) = 832
newfstatat(3, "", {st_mode=S_IFREG|0555, st_size=52576, ...}, AT_EMPTY_PATH) = 0
mmap(NULL, 45128, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fbf8e68f000
mmap(0x7fbf8e692000, 20480, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x3000) = 0x7fbf8e692000
mmap(0x7fbf8e697000, 8192, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x8000) = 0x7fbf8e697000
mmap(0x7fbf8e699000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xa000) = 0x7fbf8e699000
close(3)                                = 0
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fbf8eaea000
mmap(NULL, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fbf8eae7000
arch_prctl(ARCH_SET_FS, 0x7fbf8eae77c0) = 0
set_tid_address(0x7fbf8eae7a90)         = 85744
set_robust_list(0x7fbf8eae7aa0, 24)     = 0
rseq(0x7fbf8eae80e0, 0x20, 0, 0x53053053) = 0
mprotect(0x7fbf8e30d000, 16384, PROT_READ) = 0
mprotect(0x7fbf8e699000, 4096, PROT_READ) = 0
mprotect(0x7fbf8ebee000, 4096, PROT_READ) = 0
mprotect(0x7fbf8eaf4000, 4096, PROT_READ) = 0
mprotect(0x7fbf8e6d7000, 4096, PROT_READ) = 0
mprotect(0x7fbf8e6f8000, 4096, PROT_READ) = 0
mprotect(0x7fbf8e3fe000, 4096, PROT_READ) = 0
mprotect(0x7fbf8e615000, 53248, PROT_READ) = 0
mprotect(0x7fbf8e7c5000, 4096, PROT_READ) = 0
mprotect(0x7fbf8eb17000, 4096, PROT_READ) = 0
mprotect(0x7fbf8e7fe000, 4096, PROT_READ) = 0
mprotect(0x7fbf8ebe9000, 4096, PROT_READ) = 0
mprotect(0x7fbf8ebb6000, 4096, PROT_READ) = 0
mprotect(0x7fbf8ebc4000, 4096, PROT_READ) = 0
mprotect(0x7fbf8ec0d000, 4096, PROT_READ) = 0
mprotect(0x7fbf8ead9000, 49152, PROT_READ) = 0
mprotect(0x6e5000, 77824, PROT_READ)    = 0
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fbf8e68d000
mprotect(0x7fbf8ec42000, 8192, PROT_READ) = 0
prlimit64(0, RLIMIT_STACK, NULL, {rlim_cur=8192*1024, rlim_max=RLIM64_INFINITY}) = 0
prctl(PR_CAPBSET_READ, CAP_MAC_OVERRIDE) = 1
prctl(PR_CAPBSET_READ, 0x30 /* CAP_??? */) = -1 EINVAL (Invalid argument)
prctl(PR_CAPBSET_READ, CAP_CHECKPOINT_RESTORE) = 1
prctl(PR_CAPBSET_READ, 0x2c /* CAP_??? */) = -1 EINVAL (Invalid argument)
prctl(PR_CAPBSET_READ, 0x2a /* CAP_??? */) = -1 EINVAL (Invalid argument)
prctl(PR_CAPBSET_READ, 0x29 /* CAP_??? */) = -1 EINVAL (Invalid argument)
getrandom("\x53\xf1\xe2\x7b\xc2\xde\xe6\x06", 8, GRND_NONBLOCK) = 8
brk(NULL)                               = 0x878000
brk(0x899000)                           = 0x899000
futex(0x7fbf8e6236bc, FUTEX_WAKE_PRIVATE, 2147483647) = 0
rt_sigaction(SIGPIPE, {sa_handler=SIG_IGN, sa_mask=[PIPE], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7fbf8e172d60}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
socket(AF_INET, SOCK_STREAM, IPPROTO_IP) = 3
bind(3, {sa_family=AF_INET, sin_port=htons(0), sin_addr=inet_addr("127.0.0.1")}, 16) = 0
connect(3, {sa_family=AF_INET, sin_port=htons(5037), sin_addr=inet_addr("127.0.0.1")}, 16) = 0
setsockopt(3, SOL_SOCKET, SO_KEEPALIVE, [1], 4) = 0
setsockopt(3, SOL_TCP, TCP_KEEPIDLE, [1], 4) = 0
setsockopt(3, SOL_TCP, TCP_KEEPINTVL, [1], 4) = 0
setsockopt(3, SOL_TCP, TCP_KEEPCNT, [10], 4) = 0
setsockopt(3, SOL_TCP, TCP_NODELAY, [1], 4) = 0
write(3, "000chost:version", 16)        = 16
read(3, "SSH-", 4)                      = 4
close(3)                                = 0
futex(0x6f8af4, FUTEX_WAKE_PRIVATE, 2147483647) = 0
readlink("/proc/self/exe", "/nix/store/b0w8p5pvdbiva53vf7cn9"..., 4096) = 72
write(2, "adb: ", 5adb: )                    = 5
write(2, "failed to check server version: "..., 69failed to check server version: protocol fault (status 53 53 48 2d?!)) = 69
write(2, "\n", 1
)                       = 1
exit_group(1)                           = ?
+++ exited with 1 +++
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.47, NixOS, 23.05 (Stoat), 23.05.3103.841889913dfd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05, nixos-hardware"`
 - channels(imincik): `"home-manager-23.05.tar.gz, nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253093
