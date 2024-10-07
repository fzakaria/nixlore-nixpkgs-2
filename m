From: "florentc" <florentc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CodeQl can not execute java tool
Date: Mon, 07 Oct 2024 16:42:14 +0000
Message-ID: <160981.c2397413426@nixpkgs.nixlore.dev>
In-Reply-To: <160981@nixpkgs.nixlore.dev>
References: <160981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160981#issuecomment-2397413426
X-GitHub-Login: florentc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmlb @pinpox have you been able to solve this eventually?

I do not get the exact same output as you all but the issue is the same: it fails because of dynamically linked libraries in the `preload_tracer` executable provided by the binary sources.

```
Running build command: [/nix/store/8nxbd6aj44w0qfi5a7r5j8m4y027gdri-codeql-2.16.1/codeql/java/tools/autobuild.sh]
[2024-10-07 18:46:14] [build-stderr] Could not start dynamically linked executable: /nix/store/8nxbd6aj44w0qfi5a7r5j8m4y027gdri-codeql-2.16.1/codeql/tools/linux64/preload_tracer
[2024-10-07 18:46:14] [ERROR] Spawned process exited abnormally (code 127; tried to run: [/nix/store/8nxbd6aj44w0qfi5a7r5j8m4y027gdri-codeql-2.16.1/codeql/tools/linux64/preload_tracer, /nix/store/8nxbd6aj44w0qfi5a7r5j8m4y027gdri-codeql-2.16.1/codeql/java/tools/autobuild.sh])
[2024-10-07 18:46:14] [build-stderr] NixOS cannot run dynamically linked executables intended for generic
[2024-10-07 18:46:14] [build-stderr] linux environments out of the box. For more information, see:
[2024-10-07 18:46:14] [build-stderr] https://nix.dev/permalink/stub-ld
A fatal error occurred: Exit status 127 from command: [/nix/store/8nxbd6aj44w0qfi5a7r5j8m4y027gdri-codeql-2.16.1/codeql/java/tools/autobuild.sh]
```

When I `ldd` it, I see no clear missing libraries.

When I `strace` database creation, I get `ENOENT` (No such file or directory) issues

```
openat(AT_FDCWD, "/nix/store/z7nr6aqlzv51pk5ar8bgzg2alfqvi8fd-ncurses-6.4.20221231/lib/glibc-hwcaps/x86-64-v4/libreadline.so.8", O_RD
ONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/z7nr6aqlzv51pk5ar8bgzg2alfqvi8fd-ncurses-6.4.20221231/lib/glibc-hwcaps/x86-64-v3/libreadline.so.8", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/z7nr6aqlzv51pk5ar8bgzg2alfqvi8fd-ncurses-6.4.20221231/lib/glibc-hwcaps/x86-64-v2/libreadline.so.8", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/z7nr6aqlzv51pk5ar8bgzg2alfqvi8fd-ncurses-6.4.20221231/lib/libreadline.so.8", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/xxcf5gwyn5pldv4b4wa2jw6vqg7v55y6-readline-8.2p10/lib/glibc-hwcaps/x86-
64-v4/libreadline.so.8", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/xxcf5gwyn5pldv4b4wa2jw6vqg7v55y6-readline-8.2p10/lib/glibc-hwcaps/x86-64-v3/libreadline.so.8", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/xxcf5gwyn5pldv4b4wa2jw6vqg7v55y6-readline-8.2p10/lib/glibc-hwcaps/x86-64-v2/libreadline.so.8", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/z7nr6aqlzv51pk5ar8bgzg2alfqvi8fd-ncurses-6.4.20221231/lib/libhistory.so.8", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/z7nr6aqlzv51pk5ar8bgzg2alfqvi8fd-ncurses-6.4.20221231/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/xxcf5gwyn5pldv4b4wa2jw6vqg7v55y6-readline-8.2p10/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/3dyw8dzj9ab4m8hv5dpyx7zii8d0w6fi-glibc-2.39-52/lib/glibc-hwcaps/x86-64-v4/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/3dyw8dzj9ab4m8hv5dpyx7zii8d0w6fi-glibc-2.39-52/lib/glibc-hwcaps/x86-64-v3/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/3dyw8dzj9ab4m8hv5dpyx7zii8d0w6fi-glibc-2.39-52/lib/glibc-hwcaps/x86-64-v2/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/z7nr6aqlzv51pk5ar8bgzg2alfqvi8fd-ncurses-6.4.20221231/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/xxcf5gwyn5pldv4b4wa2jw6vqg7v55y6-readline-8.2p10/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/3dyw8dzj9ab4m8hv5dpyx7zii8d0w6fi-glibc-2.39-52/lib/gconv/gconv-modules.cache", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
```

I tried to provide `glibc`, `ncurses`, and `readline` in the environment, to no avail. I also tried to point to the respective libs (absolute path in the nix store) in the `LD_LIBRARY_PATH` environment variable, and also to use `patchelf` on `preload_tracer`.

It doesn't seem this package has a lot of users and the issue is quite old, so out of curiosity, to the people involved in this issue: what is your alternative go-to way to use codeql on NixOS?
