From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildCrystalPackage doesn't link amber properly
Date: Mon, 08 Aug 2022 23:45:16 +0000
Message-ID: <185740.c1208732717@nixpkgs.nixlore.dev>
In-Reply-To: <185740@nixpkgs.nixlore.dev>
References: <185740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185740#issuecomment-1208732717
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`strace -e file` for the linker
```
37728 access("/etc/ld-nix.so.preload", R_OK) = -1 ENOENT (No such file or directory)
37728 openat(AT_FDCWD, "/nix/store/scd5n7xsn0hh0lvhhnycr9gx0h8xfzsl-glibc-2.34-210/lib/glibc-hwcaps/x86-64-v3/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
37728 newfstatat(AT_FDCWD, "/nix/store/scd5n7xsn0hh0lvhhnycr9gx0h8xfzsl-glibc-2.34-210/lib/glibc-hwcaps/x86-64-v3", 0x7fffffff9f80, 0) = -1 ENOENT (No such file or directory)
37728 openat(AT_FDCWD, "/nix/store/scd5n7xsn0hh0lvhhnycr9gx0h8xfzsl-glibc-2.34-210/lib/glibc-hwcaps/x86-64-v2/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
37728 newfstatat(AT_FDCWD, "/nix/store/scd5n7xsn0hh0lvhhnycr9gx0h8xfzsl-glibc-2.34-210/lib/glibc-hwcaps/x86-64-v2", 0x7fffffff9f80, 0) = -1 ENOENT (No such file or directory)
37728 openat(AT_FDCWD, "/nix/store/scd5n7xsn0hh0lvhhnycr9gx0h8xfzsl-glibc-2.34-210/lib/tls/haswell/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
37728 newfstatat(AT_FDCWD, "/nix/store/scd5n7xsn0hh0lvhhnycr9gx0h8xfzsl-glibc-2.34-210/lib/tls/haswell/x86_64", 0x7fffffff9f80, 0) = -1 ENOENT (No such file or directory)
37728 openat(AT_FDCWD, "/nix/store/scd5n7xsn0hh0lvhhnycr9gx0h8xfzsl-glibc-2.34-210/lib/tls/haswell/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
37728 newfstatat(AT_FDCWD, "/nix/store/scd5n7xsn0hh0lvhhnycr9gx0h8xfzsl-glibc-2.34-210/lib/tls/haswell", 0x7fffffff9f80, 0) = -1 ENOENT (No such file or directory)
37728 openat(AT_FDCWD, "/nix/store/scd5n7xsn0hh0lvhhnycr9gx0h8xfzsl-glibc-2.34-210/lib/tls/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
37728 newfstatat(AT_FDCWD, "/nix/store/scd5n7xsn0hh0lvhhnycr9gx0h8xfzsl-glibc-2.34-210/lib/tls/x86_64", 0x7fffffff9f80, 0) = -1 ENOENT (No such file or directory)
37728 openat(AT_FDCWD, "/nix/store/scd5n7xsn0hh0lvhhnycr9gx0h8xfzsl-glibc-2.34-210/lib/tls/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
37728 newfstatat(AT_FDCWD, "/nix/store/scd5n7xsn0hh0lvhhnycr9gx0h8xfzsl-glibc-2.34-210/lib/tls", 0x7fffffff9f80, 0) = -1 ENOENT (No such file or directory)
37728 openat(AT_FDCWD, "/nix/store/scd5n7xsn0hh0lvhhnycr9gx0h8xfzsl-glibc-2.34-210/lib/haswell/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
37728 newfstatat(AT_FDCWD, "/nix/store/scd5n7xsn0hh0lvhhnycr9gx0h8xfzsl-glibc-2.34-210/lib/haswell/x86_64", 0x7fffffff9f80, 0) = -1 ENOENT (No such file or directory)
37728 openat(AT_FDCWD, "/nix/store/scd5n7xsn0hh0lvhhnycr9gx0h8xfzsl-glibc-2.34-210/lib/haswell/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
37728 newfstatat(AT_FDCWD, "/nix/store/scd5n7xsn0hh0lvhhnycr9gx0h8xfzsl-glibc-2.34-210/lib/haswell", 0x7fffffff9f80, 0) = -1 ENOENT (No such file or directory)
37728 openat(AT_FDCWD, "/nix/store/scd5n7xsn0hh0lvhhnycr9gx0h8xfzsl-glibc-2.34-210/lib/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
37728 newfstatat(AT_FDCWD, "/nix/store/scd5n7xsn0hh0lvhhnycr9gx0h8xfzsl-glibc-2.34-210/lib/x86_64", 0x7fffffff9f80, 0) = -1 ENOENT (No such file or directory)
37728 openat(AT_FDCWD, "/nix/store/scd5n7xsn0hh0lvhhnycr9gx0h8xfzsl-glibc-2.34-210/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = 3
37728 newfstatat(3, "", {st_mode=S_IFREG|0555, st_size=15616, ...}, AT_EMPTY_PATH) = 0
37728 openat(AT_FDCWD, "/nix/store/scd5n7xsn0hh0lvhhnycr9gx0h8xfzsl-glibc-2.34-210/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
37728 newfstatat(3, "", {st_mode=S_IFREG|0555, st_size=2350008, ...}, AT_EMPTY_PATH) = 0
37728 openat(AT_FDCWD, "/dev/tty", O_RDWR|O_NONBLOCK) = -1 ENXIO (No such device or address)
37728 newfstatat(AT_FDCWD, "/homeless-shelter/.cache/crystal/build-source-lib-teeplate-src-lib-file_tree-macros-directory.cr", {st_mode=S_IFDIR|0755, st_size=72, ...}, 0) = 0
37728 newfstatat(AT_FDCWD, ".", {st_mode=S_IFDIR|0755, st_size=72, ...}, 0) = 0
37728 newfstatat(AT_FDCWD, "/homeless-shelter", {st_mode=S_IFDIR|0755, st_size=12, ...}, 0) = 0
37728 newfstatat(AT_FDCWD, "/homeless-shelter/.cache", {st_mode=S_IFDIR|0755, st_size=14, ...}, 0) = 0
37728 newfstatat(AT_FDCWD, "/homeless-shelter/.cache/crystal", {st_mode=S_IFDIR|0755, st_size=184, ...}, 0) = 0
37728 newfstatat(AT_FDCWD, "/homeless-shelter/.cache/crystal/build-source-lib-teeplate-src-lib-file_tree-macros-directory.cr", {st_mode=S_IFDIR|0755, st_size=72, ...}, 0) = 0
37728 newfstatat(AT_FDCWD, "/build", {st_mode=S_IFDIR|0700, st_size=140, ...}, 0) = 0
37728 openat(AT_FDCWD, "/nix/store/ag2bpk0lzjvj409znklrz5krkpc5imzs-gcc-wrapper-11.3.0/bin/ld", O_RDONLY) = 3
37728 newfstatat(AT_FDCWD, "/nix/store/ag2bpk0lzjvj409znklrz5krkpc5imzs-gcc-wrapper-11.3.0/bin/ld", {st_mode=S_IFREG|0555, st_size=9301, ...}, 0) = 0
37728 newfstatat(255, "", {st_mode=S_IFREG|0555, st_size=9301, ...}, AT_EMPTY_PATH) = 0
37728 openat(AT_FDCWD, "/nix/store/wp7kc5y840ldi5sd8j81fj4dabccff2d-binutils-wrapper-2.38/nix-support/utils.bash", O_RDONLY) = 3
37728 newfstatat(3, "", {st_mode=S_IFREG|0444, st_size=5045, ...}, AT_EMPTY_PATH) = 0
37728 exit_group(1)                     = ?
37728 +++ exited with 1 +++
```

Nothing obviously failing as far as I can tell. But no specific error message either.
