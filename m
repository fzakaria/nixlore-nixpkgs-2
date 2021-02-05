From: "novoxd" <novoxd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vaapi + i915 is not working (again)
Date: Fri, 05 Feb 2021 13:39:22 +0000
Message-ID: <112031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112031
X-GitHub-Login: novoxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Issue description**
```
vainfo
libva info: VA-API version 1.8.0
libva info: Trying to open /run/opengl-driver/lib/dri/iHD_drv_video.so
libva info: Trying to open /usr/lib/dri/iHD_drv_video.so
libva info: Trying to open /usr/lib32/dri/iHD_drv_video.so
libva info: va_openDriver() returns -1
libva info: Trying to open /run/opengl-driver/lib/dri/i965_drv_video.so
libva info: Found init function __vaDriverInit_1_8
libva error: /run/opengl-driver/lib/dri/i965_drv_video.so init failed
libva info: va_openDriver() returns -1
vaInitialize failed with error code -1 (unknown libva error),exit
```
It seems that there is a wrong path for *.so files:
```
strace vainfo
execve("/home/jane/.nix-profile/bin/vainfo", ["vainfo"], 0x7ffe28f5f0c0 /* 60 vars */) = 0
brk(NULL)                               = 0x1552000
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f645f185000
access("/etc/ld-nix.so.preload", R_OK)  = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/bak4nw9fzy1rmghmic4k05bx47a1al2g-libva-2.8.0/lib/tls/haswell/x86_64/libva.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/bak4nw9fzy1rmghmic4k05bx47a1al2g-libva-2.8.0/lib/tls/haswell/x86_64", 0x7ffcb80d6770) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/bak4nw9fzy1rmghmic4k05bx47a1al2g-libva-2.8.0/lib/tls/haswell/libva.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/bak4nw9fzy1rmghmic4k05bx47a1al2g-libva-2.8.0/lib/tls/haswell", 0x7ffcb80d6770) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/bak4nw9fzy1rmghmic4k05bx47a1al2g-libva-2.8.0/lib/tls/x86_64/libva.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/bak4nw9fzy1rmghmic4k05bx47a1al2g-libva-2.8.0/lib/tls/x86_64", 0x7ffcb80d6770) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/bak4nw9fzy1rmghmic4k05bx47a1al2g-libva-2.8.0/lib/tls/libva.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/bak4nw9fzy1rmghmic4k05bx47a1al2g-libva-2.8.0/lib/tls", 0x7ffcb80d6770) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/bak4nw9fzy1rmghmic4k05bx47a1al2g-libva-2.8.0/lib/haswell/x86_64/libva.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/bak4nw9fzy1rmghmic4k05bx47a1al2g-libva-2.8.0/lib/haswell/x86_64", 0x7ffcb80d6770) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/bak4nw9fzy1rmghmic4k05bx47a1al2g-libva-2.8.0/lib/haswell/libva.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/bak4nw9fzy1rmghmic4k05bx47a1al2g-libva-2.8.0/lib/haswell", 0x7ffcb80d6770) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/bak4nw9fzy1rmghmic4k05bx47a1al2g-libva-2.8.0/lib/x86_64/libva.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/bak4nw9fzy1rmghmic4k05bx47a1al2g-libva-2.8.0/lib/x86_64", 0x7ffcb80d6770) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/bak4nw9fzy1rmghmic4k05bx47a1al2g-libva-2.8.0/lib/libva.so.2", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\2004\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=176360, ...}) = 0
mmap(NULL, 165984, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f645f15c000
mmap(0x7f645f15f000, 86016, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x3000) = 0x7f645f15f000
mmap(0x7f645f174000, 61440, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x18000) = 0x7f645f174000
mmap(0x7f645f183000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x26000) = 0x7f645f183000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/bak4nw9fzy1rmghmic4k05bx47a1al2g-libva-2.8.0/lib/libX11.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/dpdcwiikcd4gq0cwrhq7k1jn2n4v3v38-libX11-1.6.12/lib/tls/haswell/x86_64/libX11.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/dpdcwiikcd4gq0cwrhq7k1jn2n4v3v38-libX11-1.6.12/lib/tls/haswell/x86_64", 0x7ffcb80d6750) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/dpdcwiikcd4gq0cwrhq7k1jn2n4v3v38-libX11-1.6.12/lib/tls/haswell/libX11.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/dpdcwiikcd4gq0cwrhq7k1jn2n4v3v38-libX11-1.6.12/lib/tls/haswell", 0x7ffcb80d6750) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/dpdcwiikcd4gq0cwrhq7k1jn2n4v3v38-libX11-1.6.12/lib/tls/x86_64/libX11.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/dpdcwiikcd4gq0cwrhq7k1jn2n4v3v38-libX11-1.6.12/lib/tls/x86_64", 0x7ffcb80d6750) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/dpdcwiikcd4gq0cwrhq7k1jn2n4v3v38-libX11-1.6.12/lib/tls/libX11.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/dpdcwiikcd4gq0cwrhq7k1jn2n4v3v38-libX11-1.6.12/lib/tls", 0x7ffcb80d6750) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/dpdcwiikcd4gq0cwrhq7k1jn2n4v3v38-libX11-1.6.12/lib/haswell/x86_64/libX11.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/dpdcwiikcd4gq0cwrhq7k1jn2n4v3v38-libX11-1.6.12/lib/haswell/x86_64", 0x7ffcb80d6750) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/dpdcwiikcd4gq0cwrhq7k1jn2n4v3v38-libX11-1.6.12/lib/haswell/libX11.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/dpdcwiikcd4gq0cwrhq7k1jn2n4v3v38-libX11-1.6.12/lib/haswell", 0x7ffcb80d6750) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/dpdcwiikcd4gq0cwrhq7k1jn2n4v3v38-libX11-1.6.12/lib/x86_64/libX11.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/dpdcwiikcd4gq0cwrhq7k1jn2n4v3v38-libX11-1.6.12/lib/x86_64", 0x7ffcb80d6750) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/dpdcwiikcd4gq0cwrhq7k1jn2n4v3v38-libX11-1.6.12/lib/libX11.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0`\t\2\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=1431208, ...}) = 0
mmap(NULL, 1326456, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f645f018000
mprotect(0x7f645f036000, 1179648, PROT_NONE) = 0
mmap(0x7f645f036000, 569344, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1e000) = 0x7f645f036000
mmap(0x7f645f0c1000, 606208, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xa9000) = 0x7f645f0c1000
mmap(0x7f645f156000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x13d000) = 0x7f645f156000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/bak4nw9fzy1rmghmic4k05bx47a1al2g-libva-2.8.0/lib/libva-x11.so.2", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\240#\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=32384, ...}) = 0
mmap(NULL, 29000, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f645f010000
mmap(0x7f645f012000, 12288, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f645f012000
mmap(0x7f645f015000, 4096, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x5000) = 0x7f645f015000
mmap(0x7f645f016000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x5000) = 0x7f645f016000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/bak4nw9fzy1rmghmic4k05bx47a1al2g-libva-2.8.0/lib/libva-drm.so.2", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\300\21\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=17232, ...}) = 0
mmap(NULL, 16400, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f645f00b000
mmap(0x7f645f00c000, 4096, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1000) = 0x7f645f00c000
mmap(0x7f645f00d000, 4096, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f645f00d000
mmap(0x7f645f00e000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f645f00e000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/bak4nw9fzy1rmghmic4k05bx47a1al2g-libva-2.8.0/lib/libwayland-client.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/dpdcwiikcd4gq0cwrhq7k1jn2n4v3v38-libX11-1.6.12/lib/libwayland-client.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2jfbxljx39mg2nd6614iikdpcgi1jc3i-wayland-1.18.0/lib/tls/haswell/x86_64/libwayland-client.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/2jfbxljx39mg2nd6614iikdpcgi1jc3i-wayland-1.18.0/lib/tls/haswell/x86_64", 0x7ffcb80d66f0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2jfbxljx39mg2nd6614iikdpcgi1jc3i-wayland-1.18.0/lib/tls/haswell/libwayland-client.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/2jfbxljx39mg2nd6614iikdpcgi1jc3i-wayland-1.18.0/lib/tls/haswell", 0x7ffcb80d66f0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2jfbxljx39mg2nd6614iikdpcgi1jc3i-wayland-1.18.0/lib/tls/x86_64/libwayland-client.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/2jfbxljx39mg2nd6614iikdpcgi1jc3i-wayland-1.18.0/lib/tls/x86_64", 0x7ffcb80d66f0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2jfbxljx39mg2nd6614iikdpcgi1jc3i-wayland-1.18.0/lib/tls/libwayland-client.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/2jfbxljx39mg2nd6614iikdpcgi1jc3i-wayland-1.18.0/lib/tls", 0x7ffcb80d66f0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2jfbxljx39mg2nd6614iikdpcgi1jc3i-wayland-1.18.0/lib/haswell/x86_64/libwayland-client.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/2jfbxljx39mg2nd6614iikdpcgi1jc3i-wayland-1.18.0/lib/haswell/x86_64", 0x7ffcb80d66f0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2jfbxljx39mg2nd6614iikdpcgi1jc3i-wayland-1.18.0/lib/haswell/libwayland-client.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/2jfbxljx39mg2nd6614iikdpcgi1jc3i-wayland-1.18.0/lib/haswell", 0x7ffcb80d66f0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2jfbxljx39mg2nd6614iikdpcgi1jc3i-wayland-1.18.0/lib/x86_64/libwayland-client.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/2jfbxljx39mg2nd6614iikdpcgi1jc3i-wayland-1.18.0/lib/x86_64", 0x7ffcb80d66f0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2jfbxljx39mg2nd6614iikdpcgi1jc3i-wayland-1.18.0/lib/libwayland-client.so.0", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0`d\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=80584, ...}) = 0
mmap(NULL, 70440, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f645eff9000
mmap(0x7f645efff000, 24576, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x6000) = 0x7f645efff000
mmap(0x7f645f005000, 12288, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xc000) = 0x7f645f005000
mmap(0x7f645f008000, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xe000) = 0x7f645f008000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/bak4nw9fzy1rmghmic4k05bx47a1al2g-libva-2.8.0/lib/libva-wayland.so.2", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\300\"\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=27488, ...}) = 0
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f645eff7000
mmap(NULL, 24848, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f645eff0000
mmap(0x7f645eff2000, 8192, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f645eff2000
mmap(0x7f645eff4000, 4096, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x4000) = 0x7f645eff4000
mmap(0x7f645eff5000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x4000) = 0x7f645eff5000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/bak4nw9fzy1rmghmic4k05bx47a1al2g-libva-2.8.0/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/dpdcwiikcd4gq0cwrhq7k1jn2n4v3v38-libX11-1.6.12/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2jfbxljx39mg2nd6614iikdpcgi1jc3i-wayland-1.18.0/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/tls/haswell/x86_64/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/tls/haswell/x86_64", 0x7ffcb80d66b0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/tls/haswell/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/tls/haswell", 0x7ffcb80d66b0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/tls/x86_64/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/tls/x86_64", 0x7ffcb80d66b0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/tls/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/tls", 0x7ffcb80d66b0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/haswell/x86_64/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/haswell/x86_64", 0x7ffcb80d66b0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/haswell/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/haswell", 0x7ffcb80d66b0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/x86_64/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/x86_64", 0x7ffcb80d66b0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\360k\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=145056, ...}) = 0
mmap(NULL, 131512, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f645efcf000
mmap(0x7f645efd5000, 61440, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x6000) = 0x7f645efd5000
mmap(0x7f645efe4000, 24576, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x15000) = 0x7f645efe4000
mmap(0x7f645efea000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1a000) = 0x7f645efea000
mmap(0x7f645efec000, 12728, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f645efec000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/bak4nw9fzy1rmghmic4k05bx47a1al2g-libva-2.8.0/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/dpdcwiikcd4gq0cwrhq7k1jn2n4v3v38-libX11-1.6.12/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2jfbxljx39mg2nd6614iikdpcgi1jc3i-wayland-1.18.0/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\300=\2\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=2055760, ...}) = 0
mmap(NULL, 1828032, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f645ee10000
mmap(0x7f645ee32000, 1327104, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x22000) = 0x7f645ee32000
mmap(0x7f645ef76000, 323584, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x166000) = 0x7f645ef76000
mmap(0x7f645efc5000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1b4000) = 0x7f645efc5000
mmap(0x7f645efcb000, 13504, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f645efcb000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0 \21\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=18400, ...}) = 0
mmap(NULL, 16528, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f645ee0b000
mmap(0x7f645ee0c000, 4096, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1000) = 0x7f645ee0c000
mmap(0x7f645ee0d000, 4096, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f645ee0d000
mmap(0x7f645ee0e000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f645ee0e000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/cb2cv5p347nzj51ifmcwqrfm179c1ahj-libxcb-1.13.1/lib/tls/haswell/x86_64/libxcb.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/cb2cv5p347nzj51ifmcwqrfm179c1ahj-libxcb-1.13.1/lib/tls/haswell/x86_64", 0x7ffcb80d6650) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/cb2cv5p347nzj51ifmcwqrfm179c1ahj-libxcb-1.13.1/lib/tls/haswell/libxcb.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/cb2cv5p347nzj51ifmcwqrfm179c1ahj-libxcb-1.13.1/lib/tls/haswell", 0x7ffcb80d6650) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/cb2cv5p347nzj51ifmcwqrfm179c1ahj-libxcb-1.13.1/lib/tls/x86_64/libxcb.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/cb2cv5p347nzj51ifmcwqrfm179c1ahj-libxcb-1.13.1/lib/tls/x86_64", 0x7ffcb80d6650) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/cb2cv5p347nzj51ifmcwqrfm179c1ahj-libxcb-1.13.1/lib/tls/libxcb.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/cb2cv5p347nzj51ifmcwqrfm179c1ahj-libxcb-1.13.1/lib/tls", 0x7ffcb80d6650) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/cb2cv5p347nzj51ifmcwqrfm179c1ahj-libxcb-1.13.1/lib/haswell/x86_64/libxcb.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/cb2cv5p347nzj51ifmcwqrfm179c1ahj-libxcb-1.13.1/lib/haswell/x86_64", 0x7ffcb80d6650) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/cb2cv5p347nzj51ifmcwqrfm179c1ahj-libxcb-1.13.1/lib/haswell/libxcb.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/cb2cv5p347nzj51ifmcwqrfm179c1ahj-libxcb-1.13.1/lib/haswell", 0x7ffcb80d6650) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/cb2cv5p347nzj51ifmcwqrfm179c1ahj-libxcb-1.13.1/lib/x86_64/libxcb.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/cb2cv5p347nzj51ifmcwqrfm179c1ahj-libxcb-1.13.1/lib/x86_64", 0x7ffcb80d6650) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/cb2cv5p347nzj51ifmcwqrfm179c1ahj-libxcb-1.13.1/lib/libxcb.so.1", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\20\327\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=220600, ...}) = 0
mmap(NULL, 173192, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f645ede0000
mmap(0x7f645eded000, 77824, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xd000) = 0x7f645eded000
mmap(0x7f645ee00000, 36864, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x20000) = 0x7f645ee00000
mmap(0x7f645ee09000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x28000) = 0x7f645ee09000
close(3)                                = 0
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f645edde000
openat(AT_FDCWD, "/nix/store/bak4nw9fzy1rmghmic4k05bx47a1al2g-libva-2.8.0/lib/libdrm.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/nrxj6305s3h0khzc859p82nsl1xqj9kz-libdrm-2.4.102/lib/tls/haswell/x86_64/libdrm.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/nrxj6305s3h0khzc859p82nsl1xqj9kz-libdrm-2.4.102/lib/tls/haswell/x86_64", 0x7ffcb80d6630) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/nrxj6305s3h0khzc859p82nsl1xqj9kz-libdrm-2.4.102/lib/tls/haswell/libdrm.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/nrxj6305s3h0khzc859p82nsl1xqj9kz-libdrm-2.4.102/lib/tls/haswell", 0x7ffcb80d6630) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/nrxj6305s3h0khzc859p82nsl1xqj9kz-libdrm-2.4.102/lib/tls/x86_64/libdrm.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/nrxj6305s3h0khzc859p82nsl1xqj9kz-libdrm-2.4.102/lib/tls/x86_64", 0x7ffcb80d6630) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/nrxj6305s3h0khzc859p82nsl1xqj9kz-libdrm-2.4.102/lib/tls/libdrm.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/nrxj6305s3h0khzc859p82nsl1xqj9kz-libdrm-2.4.102/lib/tls", 0x7ffcb80d6630) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/nrxj6305s3h0khzc859p82nsl1xqj9kz-libdrm-2.4.102/lib/haswell/x86_64/libdrm.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/nrxj6305s3h0khzc859p82nsl1xqj9kz-libdrm-2.4.102/lib/haswell/x86_64", 0x7ffcb80d6630) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/nrxj6305s3h0khzc859p82nsl1xqj9kz-libdrm-2.4.102/lib/haswell/libdrm.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/nrxj6305s3h0khzc859p82nsl1xqj9kz-libdrm-2.4.102/lib/haswell", 0x7ffcb80d6630) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/nrxj6305s3h0khzc859p82nsl1xqj9kz-libdrm-2.4.102/lib/x86_64/libdrm.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/nrxj6305s3h0khzc859p82nsl1xqj9kz-libdrm-2.4.102/lib/x86_64", 0x7ffcb80d6630) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/nrxj6305s3h0khzc859p82nsl1xqj9kz-libdrm-2.4.102/lib/libdrm.so.2", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0V\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=93376, ...}) = 0
mmap(NULL, 84496, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f645edc9000
mmap(0x7f645edce000, 40960, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x5000) = 0x7f645edce000
mmap(0x7f645edd8000, 16384, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xf000) = 0x7f645edd8000
mmap(0x7f645eddc000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x12000) = 0x7f645eddc000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/bak4nw9fzy1rmghmic4k05bx47a1al2g-libva-2.8.0/lib/libXext.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/nrxj6305s3h0khzc859p82nsl1xqj9kz-libdrm-2.4.102/lib/libXext.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/dpdcwiikcd4gq0cwrhq7k1jn2n4v3v38-libX11-1.6.12/lib/libXext.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/0lvdcqq6sfx0ghpqp95wwaslxns5nwai-libXext-1.3.4/lib/tls/haswell/x86_64/libXext.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/0lvdcqq6sfx0ghpqp95wwaslxns5nwai-libXext-1.3.4/lib/tls/haswell/x86_64", 0x7ffcb80d6610) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/0lvdcqq6sfx0ghpqp95wwaslxns5nwai-libXext-1.3.4/lib/tls/haswell/libXext.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/0lvdcqq6sfx0ghpqp95wwaslxns5nwai-libXext-1.3.4/lib/tls/haswell", 0x7ffcb80d6610) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/0lvdcqq6sfx0ghpqp95wwaslxns5nwai-libXext-1.3.4/lib/tls/x86_64/libXext.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/0lvdcqq6sfx0ghpqp95wwaslxns5nwai-libXext-1.3.4/lib/tls/x86_64", 0x7ffcb80d6610) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/0lvdcqq6sfx0ghpqp95wwaslxns5nwai-libXext-1.3.4/lib/tls/libXext.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/0lvdcqq6sfx0ghpqp95wwaslxns5nwai-libXext-1.3.4/lib/tls", 0x7ffcb80d6610) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/0lvdcqq6sfx0ghpqp95wwaslxns5nwai-libXext-1.3.4/lib/haswell/x86_64/libXext.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/0lvdcqq6sfx0ghpqp95wwaslxns5nwai-libXext-1.3.4/lib/haswell/x86_64", 0x7ffcb80d6610) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/0lvdcqq6sfx0ghpqp95wwaslxns5nwai-libXext-1.3.4/lib/haswell/libXext.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/0lvdcqq6sfx0ghpqp95wwaslxns5nwai-libXext-1.3.4/lib/haswell", 0x7ffcb80d6610) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/0lvdcqq6sfx0ghpqp95wwaslxns5nwai-libXext-1.3.4/lib/x86_64/libXext.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/0lvdcqq6sfx0ghpqp95wwaslxns5nwai-libXext-1.3.4/lib/x86_64", 0x7ffcb80d6610) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/0lvdcqq6sfx0ghpqp95wwaslxns5nwai-libXext-1.3.4/lib/libXext.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\320C\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=94896, ...}) = 0
mmap(NULL, 84248, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f645edb4000
mmap(0x7f645edb8000, 45056, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x4000) = 0x7f645edb8000
mmap(0x7f645edc3000, 16384, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xf000) = 0x7f645edc3000
mmap(0x7f645edc7000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x12000) = 0x7f645edc7000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/bak4nw9fzy1rmghmic4k05bx47a1al2g-libva-2.8.0/lib/libXfixes.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/nrxj6305s3h0khzc859p82nsl1xqj9kz-libdrm-2.4.102/lib/libXfixes.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/dpdcwiikcd4gq0cwrhq7k1jn2n4v3v38-libX11-1.6.12/lib/libXfixes.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/0lvdcqq6sfx0ghpqp95wwaslxns5nwai-libXext-1.3.4/lib/libXfixes.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/7009y0gxdnnnyw87yqmwhhdxq4qjll6h-libXfixes-5.0.3/lib/tls/haswell/x86_64/libXfixes.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/7009y0gxdnnnyw87yqmwhhdxq4qjll6h-libXfixes-5.0.3/lib/tls/haswell/x86_64", 0x7ffcb80d65f0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/7009y0gxdnnnyw87yqmwhhdxq4qjll6h-libXfixes-5.0.3/lib/tls/haswell/libXfixes.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/7009y0gxdnnnyw87yqmwhhdxq4qjll6h-libXfixes-5.0.3/lib/tls/haswell", 0x7ffcb80d65f0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/7009y0gxdnnnyw87yqmwhhdxq4qjll6h-libXfixes-5.0.3/lib/tls/x86_64/libXfixes.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/7009y0gxdnnnyw87yqmwhhdxq4qjll6h-libXfixes-5.0.3/lib/tls/x86_64", 0x7ffcb80d65f0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/7009y0gxdnnnyw87yqmwhhdxq4qjll6h-libXfixes-5.0.3/lib/tls/libXfixes.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/7009y0gxdnnnyw87yqmwhhdxq4qjll6h-libXfixes-5.0.3/lib/tls", 0x7ffcb80d65f0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/7009y0gxdnnnyw87yqmwhhdxq4qjll6h-libXfixes-5.0.3/lib/haswell/x86_64/libXfixes.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/7009y0gxdnnnyw87yqmwhhdxq4qjll6h-libXfixes-5.0.3/lib/haswell/x86_64", 0x7ffcb80d65f0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/7009y0gxdnnnyw87yqmwhhdxq4qjll6h-libXfixes-5.0.3/lib/haswell/libXfixes.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/7009y0gxdnnnyw87yqmwhhdxq4qjll6h-libXfixes-5.0.3/lib/haswell", 0x7ffcb80d65f0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/7009y0gxdnnnyw87yqmwhhdxq4qjll6h-libXfixes-5.0.3/lib/x86_64/libXfixes.so.3", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/7009y0gxdnnnyw87yqmwhhdxq4qjll6h-libXfixes-5.0.3/lib/x86_64", 0x7ffcb80d65f0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/7009y0gxdnnnyw87yqmwhhdxq4qjll6h-libXfixes-5.0.3/lib/libXfixes.so.3", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\300!\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=31128, ...}) = 0
mmap(NULL, 28952, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f645edac000
mmap(0x7f645edae000, 12288, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f645edae000
mmap(0x7f645edb1000, 4096, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x5000) = 0x7f645edb1000
mmap(0x7f645edb2000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x5000) = 0x7f645edb2000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/mqr1hbh7jmgpmdfd7bb0yr54brb1b9xy-libffi-3.3/lib/tls/haswell/x86_64/libffi.so.7", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/mqr1hbh7jmgpmdfd7bb0yr54brb1b9xy-libffi-3.3/lib/tls/haswell/x86_64", 0x7ffcb80d65d0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mqr1hbh7jmgpmdfd7bb0yr54brb1b9xy-libffi-3.3/lib/tls/haswell/libffi.so.7", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/mqr1hbh7jmgpmdfd7bb0yr54brb1b9xy-libffi-3.3/lib/tls/haswell", 0x7ffcb80d65d0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mqr1hbh7jmgpmdfd7bb0yr54brb1b9xy-libffi-3.3/lib/tls/x86_64/libffi.so.7", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/mqr1hbh7jmgpmdfd7bb0yr54brb1b9xy-libffi-3.3/lib/tls/x86_64", 0x7ffcb80d65d0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mqr1hbh7jmgpmdfd7bb0yr54brb1b9xy-libffi-3.3/lib/tls/libffi.so.7", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/mqr1hbh7jmgpmdfd7bb0yr54brb1b9xy-libffi-3.3/lib/tls", 0x7ffcb80d65d0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mqr1hbh7jmgpmdfd7bb0yr54brb1b9xy-libffi-3.3/lib/haswell/x86_64/libffi.so.7", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/mqr1hbh7jmgpmdfd7bb0yr54brb1b9xy-libffi-3.3/lib/haswell/x86_64", 0x7ffcb80d65d0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mqr1hbh7jmgpmdfd7bb0yr54brb1b9xy-libffi-3.3/lib/haswell/libffi.so.7", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/mqr1hbh7jmgpmdfd7bb0yr54brb1b9xy-libffi-3.3/lib/haswell", 0x7ffcb80d65d0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mqr1hbh7jmgpmdfd7bb0yr54brb1b9xy-libffi-3.3/lib/x86_64/libffi.so.7", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/mqr1hbh7jmgpmdfd7bb0yr54brb1b9xy-libffi-3.3/lib/x86_64", 0x7ffcb80d65d0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mqr1hbh7jmgpmdfd7bb0yr54brb1b9xy-libffi-3.3/lib/libffi.so.7", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\320\"\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=54448, ...}) = 0
mmap(NULL, 50472, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f645ed9f000
mmap(0x7f645eda1000, 28672, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f645eda1000
mmap(0x7f645eda8000, 8192, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x9000) = 0x7f645eda8000
mmap(0x7f645edaa000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xa000) = 0x7f645edaa000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/ibfc2cx2mb935h58djiiw0vhbd685ih6-libXau-1.0.9/lib/tls/haswell/x86_64/libXau.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/ibfc2cx2mb935h58djiiw0vhbd685ih6-libXau-1.0.9/lib/tls/haswell/x86_64", 0x7ffcb80d6590) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/ibfc2cx2mb935h58djiiw0vhbd685ih6-libXau-1.0.9/lib/tls/haswell/libXau.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/ibfc2cx2mb935h58djiiw0vhbd685ih6-libXau-1.0.9/lib/tls/haswell", 0x7ffcb80d6590) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/ibfc2cx2mb935h58djiiw0vhbd685ih6-libXau-1.0.9/lib/tls/x86_64/libXau.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/ibfc2cx2mb935h58djiiw0vhbd685ih6-libXau-1.0.9/lib/tls/x86_64", 0x7ffcb80d6590) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/ibfc2cx2mb935h58djiiw0vhbd685ih6-libXau-1.0.9/lib/tls/libXau.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/ibfc2cx2mb935h58djiiw0vhbd685ih6-libXau-1.0.9/lib/tls", 0x7ffcb80d6590) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/ibfc2cx2mb935h58djiiw0vhbd685ih6-libXau-1.0.9/lib/haswell/x86_64/libXau.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/ibfc2cx2mb935h58djiiw0vhbd685ih6-libXau-1.0.9/lib/haswell/x86_64", 0x7ffcb80d6590) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/ibfc2cx2mb935h58djiiw0vhbd685ih6-libXau-1.0.9/lib/haswell/libXau.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/ibfc2cx2mb935h58djiiw0vhbd685ih6-libXau-1.0.9/lib/haswell", 0x7ffcb80d6590) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/ibfc2cx2mb935h58djiiw0vhbd685ih6-libXau-1.0.9/lib/x86_64/libXau.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/ibfc2cx2mb935h58djiiw0vhbd685ih6-libXau-1.0.9/lib/x86_64", 0x7ffcb80d6590) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/ibfc2cx2mb935h58djiiw0vhbd685ih6-libXau-1.0.9/lib/libXau.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\22\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=17704, ...}) = 0
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f645ed9d000
mmap(NULL, 16672, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f645ed98000
mmap(0x7f645ed99000, 4096, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1000) = 0x7f645ed99000
mmap(0x7f645ed9a000, 4096, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f645ed9a000
mmap(0x7f645ed9b000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f645ed9b000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/ibfc2cx2mb935h58djiiw0vhbd685ih6-libXau-1.0.9/lib/libXdmcp.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/9kk0k68mcf75b5jlw46lhxnjnal9nl7w-libXdmcp-1.1.3/lib/tls/haswell/x86_64/libXdmcp.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/9kk0k68mcf75b5jlw46lhxnjnal9nl7w-libXdmcp-1.1.3/lib/tls/haswell/x86_64", 0x7ffcb80d6570) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/9kk0k68mcf75b5jlw46lhxnjnal9nl7w-libXdmcp-1.1.3/lib/tls/haswell/libXdmcp.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/9kk0k68mcf75b5jlw46lhxnjnal9nl7w-libXdmcp-1.1.3/lib/tls/haswell", 0x7ffcb80d6570) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/9kk0k68mcf75b5jlw46lhxnjnal9nl7w-libXdmcp-1.1.3/lib/tls/x86_64/libXdmcp.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/9kk0k68mcf75b5jlw46lhxnjnal9nl7w-libXdmcp-1.1.3/lib/tls/x86_64", 0x7ffcb80d6570) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/9kk0k68mcf75b5jlw46lhxnjnal9nl7w-libXdmcp-1.1.3/lib/tls/libXdmcp.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/9kk0k68mcf75b5jlw46lhxnjnal9nl7w-libXdmcp-1.1.3/lib/tls", 0x7ffcb80d6570) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/9kk0k68mcf75b5jlw46lhxnjnal9nl7w-libXdmcp-1.1.3/lib/haswell/x86_64/libXdmcp.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/9kk0k68mcf75b5jlw46lhxnjnal9nl7w-libXdmcp-1.1.3/lib/haswell/x86_64", 0x7ffcb80d6570) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/9kk0k68mcf75b5jlw46lhxnjnal9nl7w-libXdmcp-1.1.3/lib/haswell/libXdmcp.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/9kk0k68mcf75b5jlw46lhxnjnal9nl7w-libXdmcp-1.1.3/lib/haswell", 0x7ffcb80d6570) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/9kk0k68mcf75b5jlw46lhxnjnal9nl7w-libXdmcp-1.1.3/lib/x86_64/libXdmcp.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/9kk0k68mcf75b5jlw46lhxnjnal9nl7w-libXdmcp-1.1.3/lib/x86_64", 0x7ffcb80d6570) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/9kk0k68mcf75b5jlw46lhxnjnal9nl7w-libXdmcp-1.1.3/lib/libXdmcp.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\20\"\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=30800, ...}) = 0
mmap(NULL, 28944, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f645ed90000
mmap(0x7f645ed92000, 8192, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f645ed92000
mmap(0x7f645ed94000, 8192, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x4000) = 0x7f645ed94000
mmap(0x7f645ed96000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x5000) = 0x7f645ed96000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\320\321\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=1413792, ...}) = 0
mmap(NULL, 1310744, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f645ec4f000
mmap(0x7f645ec5c000, 618496, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xd000) = 0x7f645ec5c000
mmap(0x7f645ecf3000, 634880, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xa4000) = 0x7f645ecf3000
mmap(0x7f645ed8e000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x13e000) = 0x7f645ed8e000
close(3)                                = 0
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f645ec4d000
arch_prctl(ARCH_SET_FS, 0x7f645ec4e1c0) = 0
mprotect(0x7f645efc5000, 16384, PROT_READ) = 0
mprotect(0x7f645ed8e000, 4096, PROT_READ) = 0
mprotect(0x7f645ed96000, 4096, PROT_READ) = 0
mprotect(0x7f645ed9b000, 4096, PROT_READ) = 0
mprotect(0x7f645edaa000, 4096, PROT_READ) = 0
mprotect(0x7f645ee0e000, 4096, PROT_READ) = 0
mprotect(0x7f645ee09000, 4096, PROT_READ) = 0
mprotect(0x7f645f156000, 4096, PROT_READ) = 0
mprotect(0x7f645edb2000, 4096, PROT_READ) = 0
mprotect(0x7f645edc7000, 4096, PROT_READ) = 0
mprotect(0x7f645eddc000, 4096, PROT_READ) = 0
mprotect(0x7f645efea000, 4096, PROT_READ) = 0
mprotect(0x7f645f183000, 4096, PROT_READ) = 0
mprotect(0x7f645f008000, 8192, PROT_READ) = 0
mprotect(0x7f645eff5000, 4096, PROT_READ) = 0
mprotect(0x7f645f00e000, 4096, PROT_READ) = 0
mprotect(0x7f645f016000, 4096, PROT_READ) = 0
mprotect(0x407000, 4096, PROT_READ)     = 0
mprotect(0x7f645f1b0000, 4096, PROT_READ) = 0
set_tid_address(0x7f645ec4e490)         = 3137
set_robust_list(0x7f645ec4e4a0, 24)     = 0
rt_sigaction(SIGRTMIN, {sa_handler=0x7f645efd5670, sa_mask=[], sa_flags=SA_RESTORER|SA_SIGINFO, sa_restorer=0x7f645efe1ee0}, NULL, 8) = 0
rt_sigaction(SIGRT_1, {sa_handler=0x7f645efd5710, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART|SA_SIGINFO, sa_restorer=0x7f645efe1ee0}, NULL, 8) = 0
rt_sigprocmask(SIG_UNBLOCK, [RTMIN RT_1], NULL, 8) = 0
prlimit64(0, RLIMIT_STACK, NULL, {rlim_cur=8192*1024, rlim_max=RLIM64_INFINITY}) = 0
brk(NULL)                               = 0x1552000
brk(0x1573000)                          = 0x1573000
socket(AF_UNIX, SOCK_STREAM|SOCK_CLOEXEC, 0) = 3
connect(3, {sa_family=AF_UNIX, sun_path="/run/user/1000/wayland-0"}, 27) = -1 ENOENT (No such file or directory)
close(3)                                = 0
socket(AF_UNIX, SOCK_STREAM|SOCK_CLOEXEC, 0) = 3
connect(3, {sa_family=AF_UNIX, sun_path=@"/tmp/.X11-unix/X0"}, 20) = 0
getpeername(3, {sa_family=AF_UNIX, sun_path=@"/tmp/.X11-unix/X0"}, [124->20]) = 0
uname({sysname="Linux", nodename="nixos", ...}) = 0
access("/home/jane/.Xauthority", R_OK)  = 0
openat(AT_FDCWD, "/home/jane/.Xauthority", O_RDONLY) = 4
fstat(4, {st_mode=S_IFREG|0600, st_size=50, ...}) = 0
read(4, "\1\0\0\5nixos\0\0010\0\22MIT-MAGIC-COOKIE-1"..., 4096) = 50
read(4, "", 4096)                       = 0
close(4)                                = 0
getsockname(3, {sa_family=AF_UNIX}, [124->2]) = 0
fcntl(3, F_GETFL)                       = 0x2 (flags O_RDWR)
fcntl(3, F_SETFL, O_RDWR|O_NONBLOCK)    = 0
fcntl(3, F_SETFD, FD_CLOEXEC)           = 0
poll([{fd=3, events=POLLIN|POLLOUT}], 1, -1) = 1 ([{fd=3, revents=POLLOUT}])
writev(3, [{iov_base="l\0\v\0\0\0\22\0\20\0\0\0", iov_len=12}, {iov_base="", iov_len=0}, {iov_base="MIT-MAGIC-COOKIE-1", iov_len=18}, {iov_base="\0\0", iov_len=2}, {iov_base="v\1\375$z\347.Yh\305\270\0J\344x\212", iov_len=16}, {iov_base="", iov_len=0}], 6) = 48
recvfrom(3, 0x15548e0, 8, 0, NULL, NULL) = -1 EAGAIN (Resource temporarily unavailable)
poll([{fd=3, events=POLLIN}], 1, -1)    = 1 ([{fd=3, revents=POLLIN}])
recvfrom(3, "\1\0\v\0\0\0\17\3", 8, 0, NULL, NULL) = 8
recvfrom(3, "\20B\267\0\0\0\200\3\377\377\37\0\0\1\0\0\24\0\377\377\1\7\0\0  \10\377\0\0\0\0"..., 3132, 0, NULL, NULL) = 3132
poll([{fd=3, events=POLLIN|POLLOUT}], 1, -1) = 1 ([{fd=3, revents=POLLOUT}])
writev(3, [{iov_base="b\0\5\0\f\0\0\0BIG-REQUESTS", iov_len=20}], 1) = 20
poll([{fd=3, events=POLLIN}], 1, -1)    = 1 ([{fd=3, revents=POLLIN}])
recvmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="\1\0\1\0\0\0\0\0\1\205\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0", iov_len=4096}], msg_iovlen=1, msg_controllen=0, msg_flags=0}, 0) = 32
poll([{fd=3, events=POLLIN|POLLOUT}], 1, -1) = 1 ([{fd=3, revents=POLLOUT}])
writev(3, [{iov_base="\205\0\1\0", iov_len=4}], 1) = 4
poll([{fd=3, events=POLLIN}], 1, -1)    = 1 ([{fd=3, revents=POLLIN}])
recvmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="\1\0\2\0\0\0\0\0\377\377?\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0", iov_len=4096}], msg_iovlen=1, msg_controllen=0, msg_flags=0}, 0) = 32
recvmsg(3, {msg_namelen=0}, 0)          = -1 EAGAIN (Resource temporarily unavailable)
poll([{fd=3, events=POLLIN|POLLOUT}], 1, -1) = 1 ([{fd=3, revents=POLLOUT}])
writev(3, [{iov_base="7\0\5\0\0\0\200\3a\1\0\0\10\0\0\0\377\377\377\0\24\0\6\0a\1\0\0\27\0\0\0"..., iov_len=44}, {iov_base=NULL, iov_len=0}, {iov_base="", iov_len=0}], 3) = 44
poll([{fd=3, events=POLLIN}], 1, -1)    = 1 ([{fd=3, revents=POLLIN}])
recvmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="\1\10\4\0\"\0\0\0\37\0\0\0\0\0\0\0\207\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., iov_len=4096}], msg_iovlen=1, msg_controllen=0, msg_flags=0}, 0) = 168
poll([{fd=3, events=POLLIN|POLLOUT}], 1, -1) = 1 ([{fd=3, revents=POLLOUT}])
writev(3, [{iov_base="b\0\5\0\t\0\200\3", iov_len=8}, {iov_base="XKEYBOARD", iov_len=9}, {iov_base="\0\0\0", iov_len=3}], 3) = 20
poll([{fd=3, events=POLLIN}], 1, -1)    = 1 ([{fd=3, revents=POLLIN}])
recvmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="\1\0\5\0\0\0\0\0\1\207U\211\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0", iov_len=4096}], msg_iovlen=1, msg_controllen=0, msg_flags=0}, 0) = 32
poll([{fd=3, events=POLLIN|POLLOUT}], 1, -1) = 1 ([{fd=3, revents=POLLOUT}])
writev(3, [{iov_base="\207\0\2\0\1\0\0\0", iov_len=8}, {iov_base=NULL, iov_len=0}, {iov_base="", iov_len=0}], 3) = 8
poll([{fd=3, events=POLLIN}], 1, -1)    = 1 ([{fd=3, revents=POLLIN}])
recvmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="\1\1\6\0\0\0\0\0\1\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0", iov_len=4096}], msg_iovlen=1, msg_controllen=0, msg_flags=0}, 0) = 32
openat(AT_FDCWD, "/etc/libva.conf", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/etc/libva.conf", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/etc/libva.conf", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/etc/libva.conf", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/etc/libva.conf", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/etc/libva.conf", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/etc/libva.conf", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/etc/libva.conf", O_RDONLY) = -1 ENOENT (No such file or directory)
write(2, "libva info: VA-API version 1.8.0"..., 33libva info: VA-API version 1.8.0
) = 33
poll([{fd=3, events=POLLIN|POLLOUT}], 1, -1) = 1 ([{fd=3, revents=POLLOUT}])
writev(3, [{iov_base="b\0\3\0\4\0\0\0", iov_len=8}, {iov_base="DRI2", iov_len=4}, {iov_base="", iov_len=0}], 3) = 12
poll([{fd=3, events=POLLIN}], 1, -1)    = 1 ([{fd=3, revents=POLLIN}])
recvmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="\1\0\7\0\0\0\0\0\1\233w\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0", iov_len=4096}], msg_iovlen=1, msg_controllen=0, msg_flags=0}, 0) = 32
poll([{fd=3, events=POLLIN|POLLOUT}], 1, -1) = 1 ([{fd=3, revents=POLLOUT}])
writev(3, [{iov_base="b\0\10\0\27\0\0\0", iov_len=8}, {iov_base="Generic Event Extension", iov_len=23}, {iov_base="\0", iov_len=1}], 3) = 32
poll([{fd=3, events=POLLIN}], 1, -1)    = 1 ([{fd=3, revents=POLLIN}])
recvmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="\1\0\10\0\0\0\0\0\1\200\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0", iov_len=4096}], msg_iovlen=1, msg_controllen=0, msg_flags=0}, 0) = 32
poll([{fd=3, events=POLLIN|POLLOUT}], 1, -1) = 1 ([{fd=3, revents=POLLOUT}])
writev(3, [{iov_base="\200\0\2\0\1\0\0\0", iov_len=8}, {iov_base=NULL, iov_len=0}, {iov_base="", iov_len=0}], 3) = 8
poll([{fd=3, events=POLLIN}], 1, -1)    = 1 ([{fd=3, revents=POLLIN}])
recvmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="\1\0\t\0\0\0\0\0\1\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0", iov_len=4096}], msg_iovlen=1, msg_controllen=0, msg_flags=0}, 0) = 32
poll([{fd=3, events=POLLIN|POLLOUT}], 1, -1) = 1 ([{fd=3, revents=POLLOUT}])
writev(3, [{iov_base="\233\0\3\0\1\0\0\0\2\0\0\0", iov_len=12}, {iov_base=NULL, iov_len=0}, {iov_base="", iov_len=0}], 3) = 12
poll([{fd=3, events=POLLIN}], 1, -1)    = 1 ([{fd=3, revents=POLLIN}])
recvmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="\1\0\n\0\0\0\0\0\1\0\0\0\3\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0", iov_len=4096}], msg_iovlen=1, msg_controllen=0, msg_flags=0}, 0) = 32
poll([{fd=3, events=POLLIN|POLLOUT}], 1, -1) = 1 ([{fd=3, revents=POLLOUT}])
writev(3, [{iov_base="\233\1\3\0a\1\0\0\0\0\0\0", iov_len=12}, {iov_base=NULL, iov_len=0}, {iov_base="", iov_len=0}], 3) = 12
poll([{fd=3, events=POLLIN}], 1, -1)    = 1 ([{fd=3, revents=POLLIN}])
recvmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="\1\0\v\0\5\0\0\0\4\0\0\0\16\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., iov_len=4096}], msg_iovlen=1, msg_controllen=0, msg_flags=0}, 0) = 52
openat(AT_FDCWD, "/dev/dri/card0", O_RDWR) = 4
ioctl(4, DRM_IOCTL_GET_MAGIC, 0x7ffcb80d7374) = 0
poll([{fd=3, events=POLLIN|POLLOUT}], 1, -1) = 1 ([{fd=3, revents=POLLOUT}])
writev(3, [{iov_base="\233\2\3\0a\1\0\0\1\0\0\0", iov_len=12}, {iov_base=NULL, iov_len=0}, {iov_base="", iov_len=0}], 3) = 12
poll([{fd=3, events=POLLIN}], 1, -1)    = 1 ([{fd=3, revents=POLLIN}])
recvmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="\1\0\f\0\0\0\0\0\1\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0", iov_len=4096}], msg_iovlen=1, msg_controllen=0, msg_flags=0}, 0) = 32
poll([{fd=3, events=POLLIN|POLLOUT}], 1, -1) = 1 ([{fd=3, revents=POLLOUT}])
writev(3, [{iov_base="\233\0\3\0\1\0\0\0\2\0\0\0", iov_len=12}, {iov_base=NULL, iov_len=0}, {iov_base="", iov_len=0}], 3) = 12
poll([{fd=3, events=POLLIN}], 1, -1)    = 1 ([{fd=3, revents=POLLIN}])
recvmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="\1\0\r\0\0\0\0\0\1\0\0\0\3\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0", iov_len=4096}], msg_iovlen=1, msg_controllen=0, msg_flags=0}, 0) = 32
poll([{fd=3, events=POLLIN|POLLOUT}], 1, -1) = 1 ([{fd=3, revents=POLLOUT}])
writev(3, [{iov_base="\233\1\3\0a\1\0\0\0\0\0\0", iov_len=12}, {iov_base=NULL, iov_len=0}, {iov_base="", iov_len=0}], 3) = 12
poll([{fd=3, events=POLLIN}], 1, -1)    = 1 ([{fd=3, revents=POLLIN}])
recvmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="\1\0\16\0\5\0\0\0\4\0\0\0\16\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., iov_len=4096}], msg_iovlen=1, msg_controllen=0, msg_flags=0}, 0) = 52
geteuid()                               = 1000
getuid()                                = 1000
write(2, "libva info: Trying to open /run/"..., 71libva info: Trying to open /run/opengl-driver/lib/dri/iHD_drv_video.so
) = 71
futex(0x7f645ee0f048, FUTEX_WAKE_PRIVATE, 2147483647) = 0
openat(AT_FDCWD, "/run/opengl-driver/lib/dri/iHD_drv_video.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
access("/run/opengl-driver/lib/dri/iHD_drv_video.so", F_OK) = -1 ENOENT (No such file or directory)
write(2, "libva info: Trying to open /usr/"..., 57libva info: Trying to open /usr/lib/dri/iHD_drv_video.so
) = 57
openat(AT_FDCWD, "/usr/lib/dri/iHD_drv_video.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
access("/usr/lib/dri/iHD_drv_video.so", F_OK) = -1 ENOENT (No such file or directory)
write(2, "libva info: Trying to open /usr/"..., 59libva info: Trying to open /usr/lib32/dri/iHD_drv_video.so
) = 59
openat(AT_FDCWD, "/usr/lib32/dri/iHD_drv_video.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
access("/usr/lib32/dri/iHD_drv_video.so", F_OK) = -1 ENOENT (No such file or directory)
write(2, "libva info: va_openDriver() retu"..., 39libva info: va_openDriver() returns -1
) = 39
poll([{fd=3, events=POLLIN|POLLOUT}], 1, -1) = 1 ([{fd=3, revents=POLLOUT}])
writev(3, [{iov_base="\233\0\3\0\1\0\0\0\2\0\0\0", iov_len=12}, {iov_base=NULL, iov_len=0}, {iov_base="", iov_len=0}], 3) = 12
poll([{fd=3, events=POLLIN}], 1, -1)    = 1 ([{fd=3, revents=POLLIN}])
recvmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="\1\0\17\0\0\0\0\0\1\0\0\0\3\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0", iov_len=4096}], msg_iovlen=1, msg_controllen=0, msg_flags=0}, 0) = 32
poll([{fd=3, events=POLLIN|POLLOUT}], 1, -1) = 1 ([{fd=3, revents=POLLOUT}])
writev(3, [{iov_base="\233\1\3\0a\1\0\0\0\0\0\0", iov_len=12}, {iov_base=NULL, iov_len=0}, {iov_base="", iov_len=0}], 3) = 12
poll([{fd=3, events=POLLIN}], 1, -1)    = 1 ([{fd=3, revents=POLLIN}])
recvmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="\1\0\20\0\5\0\0\0\4\0\0\0\16\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., iov_len=4096}], msg_iovlen=1, msg_controllen=0, msg_flags=0}, 0) = 52
geteuid()                               = 1000
getuid()                                = 1000
write(2, "libva info: Trying to open /run/"..., 72libva info: Trying to open /run/opengl-driver/lib/dri/i965_drv_video.so
) = 72
openat(AT_FDCWD, "/run/opengl-driver/lib/dri/i965_drv_video.so", O_RDONLY|O_CLOEXEC) = 5
read(5, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\20e\0\0\0\0\0\0"..., 832) = 832
fstat(5, {st_mode=S_IFREG|0555, st_size=8232888, ...}) = 0
mmap(NULL, 8096536, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 5, 0) = 0x7f645e494000
mmap(0x7f645e49a000, 856064, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 5, 0x6000) = 0x7f645e49a000
mmap(0x7f645e56b000, 7192576, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 5, 0xd7000) = 0x7f645e56b000
mmap(0x7f645ec47000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 5, 0x7b2000) = 0x7f645ec47000
close(5)                                = 0
openat(AT_FDCWD, "/nix/store/nrxj6305s3h0khzc859p82nsl1xqj9kz-libdrm-2.4.102/lib/libdrm_intel.so.1", O_RDONLY|O_CLOEXEC) = 5
read(5, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\200C\0\0\0\0\0\0"..., 832) = 832
fstat(5, {st_mode=S_IFREG|0555, st_size=168096, ...}) = 0
mmap(NULL, 153088, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 5, 0) = 0x7f645e46e000
mmap(0x7f645e472000, 90112, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 5, 0x4000) = 0x7f645e472000
mmap(0x7f645e488000, 40960, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 5, 0x1a000) = 0x7f645e488000
mmap(0x7f645e492000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 5, 0x23000) = 0x7f645e492000
close(5)                                = 0
openat(AT_FDCWD, "/nix/store/nrxj6305s3h0khzc859p82nsl1xqj9kz-libdrm-2.4.102/lib/libpciaccess.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/bdnpvqjmw85rmh8hgpn7mb6z0iqvwqvh-libpciaccess-0.16/lib/tls/haswell/x86_64/libpciaccess.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/bdnpvqjmw85rmh8hgpn7mb6z0iqvwqvh-libpciaccess-0.16/lib/tls/haswell/x86_64", 0x7ffcb80d61c0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/bdnpvqjmw85rmh8hgpn7mb6z0iqvwqvh-libpciaccess-0.16/lib/tls/haswell/libpciaccess.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/bdnpvqjmw85rmh8hgpn7mb6z0iqvwqvh-libpciaccess-0.16/lib/tls/haswell", 0x7ffcb80d61c0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/bdnpvqjmw85rmh8hgpn7mb6z0iqvwqvh-libpciaccess-0.16/lib/tls/x86_64/libpciaccess.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/bdnpvqjmw85rmh8hgpn7mb6z0iqvwqvh-libpciaccess-0.16/lib/tls/x86_64", 0x7ffcb80d61c0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/bdnpvqjmw85rmh8hgpn7mb6z0iqvwqvh-libpciaccess-0.16/lib/tls/libpciaccess.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/bdnpvqjmw85rmh8hgpn7mb6z0iqvwqvh-libpciaccess-0.16/lib/tls", 0x7ffcb80d61c0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/bdnpvqjmw85rmh8hgpn7mb6z0iqvwqvh-libpciaccess-0.16/lib/haswell/x86_64/libpciaccess.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/bdnpvqjmw85rmh8hgpn7mb6z0iqvwqvh-libpciaccess-0.16/lib/haswell/x86_64", 0x7ffcb80d61c0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/bdnpvqjmw85rmh8hgpn7mb6z0iqvwqvh-libpciaccess-0.16/lib/haswell/libpciaccess.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/bdnpvqjmw85rmh8hgpn7mb6z0iqvwqvh-libpciaccess-0.16/lib/haswell", 0x7ffcb80d61c0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/bdnpvqjmw85rmh8hgpn7mb6z0iqvwqvh-libpciaccess-0.16/lib/x86_64/libpciaccess.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/bdnpvqjmw85rmh8hgpn7mb6z0iqvwqvh-libpciaccess-0.16/lib/x86_64", 0x7ffcb80d61c0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/bdnpvqjmw85rmh8hgpn7mb6z0iqvwqvh-libpciaccess-0.16/lib/libpciaccess.so.0", O_RDONLY|O_CLOEXEC) = 5
read(5, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\3203\0\0\0\0\0\0"..., 832) = 832
fstat(5, {st_mode=S_IFREG|0555, st_size=51440, ...}) = 0
mmap(NULL, 45568, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 5, 0) = 0x7f645e462000
mmap(0x7f645e465000, 20480, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 5, 0x3000) = 0x7f645e465000
mmap(0x7f645e46a000, 8192, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 5, 0x8000) = 0x7f645e46a000
mmap(0x7f645e46c000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 5, 0x9000) = 0x7f645e46c000
close(5)                                = 0
mprotect(0x7f645e46c000, 4096, PROT_READ) = 0
mprotect(0x7f645e492000, 4096, PROT_READ) = 0
mprotect(0x7f645ec47000, 4096, PROT_READ) = 0
write(2, "libva info: Found init function "..., 51libva info: Found init function __vaDriverInit_1_8
) = 51
ioctl(4, DRM_IOCTL_I915_GEM_GET_APERTURE, 0x7ffcb80d7120) = 0
geteuid()                               = 1000
getuid()                                = 1000
ioctl(4, DRM_IOCTL_I915_GETPARAM, 0x7ffcb80d7130) = 0
ioctl(4, DRM_IOCTL_I915_GETPARAM, 0x7ffcb80d7130) = 0
ioctl(4, DRM_IOCTL_I915_GETPARAM, 0x7ffcb80d7130) = 0
ioctl(4, DRM_IOCTL_I915_GETPARAM, 0x7ffcb80d7130) = 0
ioctl(4, DRM_IOCTL_I915_GETPARAM, 0x7ffcb80d7130) = 0
ioctl(4, DRM_IOCTL_I915_GETPARAM, 0x7ffcb80d7130) = 0
ioctl(4, DRM_IOCTL_I915_GETPARAM, 0x7ffcb80d7130) = 0
ioctl(4, DRM_IOCTL_I915_GETPARAM, 0x7ffcb80d7130) = 0
ioctl(4, DRM_IOCTL_I915_GETPARAM, 0x7ffcb80d7130) = 0
ioctl(4, DRM_IOCTL_I915_GETPARAM, 0x7ffcb80d7130) = 0
ioctl(4, DRM_IOCTL_I915_GETPARAM, 0x7ffcb80d7130) = 0
write(2, "libva error: /run/opengl-driver/"..., 70libva error: /run/opengl-driver/lib/dri/i965_drv_video.so init failed
) = 70
write(2, "libva info: va_openDriver() retu"..., 39libva info: va_openDriver() returns -1
) = 39
write(2, "vaInitialize failed with error c"..., 66vaInitialize failed with error code -1 (unknown libva error),exit
) = 66
close(4)                                = 0
poll([{fd=3, events=POLLIN|POLLOUT}], 1, -1) = 1 ([{fd=3, revents=POLLOUT}])
writev(3, [{iov_base="<\1\2\0\0\0\200\3+\0\1\0", iov_len=12}, {iov_base=NULL, iov_len=0}, {iov_base="", iov_len=0}], 3) = 12
poll([{fd=3, events=POLLIN}], 1, -1)    = 1 ([{fd=3, revents=POLLIN}])
recvmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="\1\2\22\0\0\0\0\0\4\0\0\2\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0", iov_len=4096}], msg_iovlen=1, msg_controllen=0, msg_flags=0}, 0) = 32
shutdown(3, SHUT_RDWR)                  = 0
close(3)                                = 0
exit_group(3)                           = ?
+++ exited with 3 +++

```
Configuration:
```
  services.xserver = {
    enable = true;
    displayManager.sddm.enable = true;   
    desktopManager = {
      xterm.enable = false;
      xfce = {
        enable = true;
      };
    };
    windowManager.i3.enable = true;
    displayManager.defaultSession = "xfce";
    deviceSection = ''
        Option "DRI" "3"
        Option "TearFree" "true"
        Option "AccelMethod" "sna"          
    '';
    useGlamor = true;
  };

  nixpkgs.config.packageOverrides = pkgs: {
   vaapiIntel = pkgs.vaapiIntel.override { enableHybridCodec = true; };
  };
  hardware.opengl = {
    enable = true;
    extraPackages = with pkgs; [
      intel-compute-runtime
      #intel-media-driver # LIBVA_DRIVER_NAME=iHD
      vaapiIntel         # LIBVA_DRIVER_NAME=i965 (older but works better for Firefox/Chromium)
      vaapiVdpau
      libvdpau-va-gl
    ];
  };

  boot.kernelModules = pkgs.lib.mkBefore [ "kvm-intel" ];
  boot.initrd.kernelModules = [ "i915" ];

  services.xserver.videoDrivers = [ "intel"];
  hardware.enableAllFirmware =true;
  boot.kernelPackages = pkgs.linuxPackagesFor pkgs.linux_latest
```
**Notify maintainers**
@colemickens @eadwu
Can you please look in to this, to get a clue?

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.11, NixOS, 20.09.2947.2b9daa020d4 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.2947.2b9daa020d4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112031
