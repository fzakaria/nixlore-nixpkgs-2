From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: 5.1.1 -> 5.4.2
Date: Sun, 08 Aug 2021 12:51:27 +0000
Message-ID: <132325.c894793130@nixpkgs.nixlore.dev>
In-Reply-To: <132325@nixpkgs.nixlore.dev>
References: <132325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132325#issuecomment-894793130
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC is used for some reason even if the latest Clang is installed.

log
```
[nix-shell:~/.cache/nixpkgs-review/pr-132325-1]$ clang --version
clang version 10.0.0
Target: x86_64-unknown-linux-gnu
Thread model: posix
InstalledDir: /nix/store/y8fc00i47y0fii3r4ij7sk9q1nrv0ll5-swift-5.4.2/bin

[nix-shell:~/.cache/nixpkgs-review/pr-132325-1]$ swift --version
Swift version 5.4.2 (swift-5.4.2-RELEASE)
Target: x86_64-unknown-linux-gnu

[nix-shell:~/.cache/nixpkgs-review/pr-132325-1]$ cd ~/opt/

[nix-shell:~/opt]$ git clone --depth 1 https://github.com/vapor/toolbox.git
Cloning into 'toolbox'...
remote: Enumerating objects: 52, done.
remote: Counting objects: 100% (52/52), done.
remote: Compressing objects: 100% (48/48), done.
remote: Total 52 (delta 1), reused 22 (delta 0), pack-reused 0
Receiving objects: 100% (52/52), 26.31 KiB | 13.15 MiB/s, done.
Resolving deltas: 100% (1/1), done.

[nix-shell:~/opt]$ cd toolbox/

[nix-shell:~/opt/toolbox]$ LC_ALL=C make
swiftc ./scripts/build.swift
./scripts/build.swift:48:10: warning: 'launchPath' is deprecated: renamed to 'executableURL'
    task.launchPath = "/usr/bin/env"
         ^
./scripts/build.swift:48:10: note: use 'executableURL' instead
    task.launchPath = "/usr/bin/env"
         ^~~~~~~~~~
         executableURL
./scripts/build.swift:50:10: warning: 'launch()' is deprecated: renamed to 'run'
    task.launch()
         ^
./scripts/build.swift:50:10: note: use 'run' instead
    task.launch()
         ^~~~~~
         run
./scripts/build.swift:61:10: warning: 'launchPath' is deprecated: renamed to 'executableURL'
    task.launchPath = "/usr/bin/env"
         ^
./scripts/build.swift:61:10: note: use 'executableURL' instead
    task.launchPath = "/usr/bin/env"
         ^~~~~~~~~~
         executableURL
./scripts/build.swift:69:10: warning: 'launch()' is deprecated: renamed to 'run'
    task.launch()
         ^
./scripts/build.swift:69:10: note: use 'run' instead
    task.launch()
         ^~~~~~
         run
/nix/store/hy3lz2vfv9qq2v5jz9nzlx6mmiaq79rj-binutils-2.35.1/bin/ld.gold: warning: /nix/store/cvr0kjg2q7z2wwhjblx6c73rv422k8cm-glibc-2.33-47/lib/../lib64/Scrt1.o: unknown program property type 0xc0008002 in .note.gnu.property section
./build
$ swift build --disable-sandbox --configuration release -Xswiftc -cross-module-optimization --enable-test-discovery
warning: '--enable-test-discovery' option is deprecated; tests are automatically discovered on all platforms
/home/taku0/opt/toolbox: warning: /nix/store/hy3lz2vfv9qq2v5jz9nzlx6mmiaq79rj-binutils-2.35.1/bin/ld.gold: warning: /nix/store/cvr0kjg2q7z2wwhjblx6c73rv422k8cm-glibc-2.33-47/lib/../lib64/Scrt1.o: unknown program property type 0xc0008002 in .note.gnu.property section
Fetching https://github.com/vapor/console-kit.git from cache
Fetching https://github.com/tanner0101/mustache.git from cache
Fetching https://github.com/jpsim/Yams.git from cache
Fetching https://github.com/apple/swift-nio.git from cache
Fetching https://github.com/apple/swift-log.git from cache
Cloning https://github.com/apple/swift-log.git
Resolving https://github.com/apple/swift-log.git at 1.4.2
Cloning https://github.com/apple/swift-nio.git
Resolving https://github.com/apple/swift-nio.git at 2.31.1
Cloning https://github.com/vapor/console-kit.git
Resolving https://github.com/vapor/console-kit.git at 4.2.6
Cloning https://github.com/tanner0101/mustache.git
Resolving https://github.com/tanner0101/mustache.git at 0.1.1
Cloning https://github.com/jpsim/Yams.git
Resolving https://github.com/jpsim/Yams.git at 2.0.0
/home/taku0/opt/toolbox/.build/checkouts/Yams: warning: /nix/store/hy3lz2vfv9qq2v5jz9nzlx6mmiaq79rj-binutils-2.35.1/bin/ld.gold: warning: /nix/store/cvr0kjg2q7z2wwhjblx6c73rv422k8cm-glibc-2.33-47/lib/../lib64/Scrt1.o: unknown program property type 0xc0008002 in .note.gnu.property section
/home/taku0/opt/toolbox/.build/checkouts/mustache: warning: /nix/store/hy3lz2vfv9qq2v5jz9nzlx6mmiaq79rj-binutils-2.35.1/bin/ld.gold: warning: /nix/store/cvr0kjg2q7z2wwhjblx6c73rv422k8cm-glibc-2.33-47/lib/../lib64/Scrt1.o: unknown program property type 0xc0008002 in .note.gnu.property section
/home/taku0/opt/toolbox/.build/checkouts/console-kit: warning: /nix/store/hy3lz2vfv9qq2v5jz9nzlx6mmiaq79rj-binutils-2.35.1/bin/ld.gold: warning: /nix/store/cvr0kjg2q7z2wwhjblx6c73rv422k8cm-glibc-2.33-47/lib/../lib64/Scrt1.o: unknown program property type 0xc0008002 in .note.gnu.property section
/home/taku0/opt/toolbox/.build/checkouts/swift-nio: warning: /nix/store/hy3lz2vfv9qq2v5jz9nzlx6mmiaq79rj-binutils-2.35.1/bin/ld.gold: warning: /nix/store/cvr0kjg2q7z2wwhjblx6c73rv422k8cm-glibc-2.33-47/lib/../lib64/Scrt1.o: unknown program property type 0xc0008002 in .note.gnu.property section
/home/taku0/opt/toolbox/.build/checkouts/swift-log: warning: /nix/store/hy3lz2vfv9qq2v5jz9nzlx6mmiaq79rj-binutils-2.35.1/bin/ld.gold: warning: /nix/store/cvr0kjg2q7z2wwhjblx6c73rv422k8cm-glibc-2.33-47/lib/../lib64/Scrt1.o: unknown program property type 0xc0008002 in .note.gnu.property section
gcc: error: x86_64-unknown-linux-gnu: No such file or directory
gcc: error: x86_64-unknown-linux-gnu: No such file or directory
gcc: error: unrecognized command-line option '-target'
gcc: error: unrecognized command-line option '-fblocks'
gcc: error: x86_64-unknown-linux-gnu: No such file or directory
gcc: error: unrecognized command-line option '-target'
gcc: error: unrecognized command-line option '-fblocks'
gcc: error: unrecognized command-line option '-fmodules'; did you mean '-fmoduleinfo'?
gcc: error: unrecognized command-line option '-target'
gcc: error: unrecognized command-line option '-fmodules'; did you mean '-fmoduleinfo'?
gcc: error: unrecognized command-line option '-fblocks'
gcc: error: unrecognized command-line option '-fmodules'; did you mean '-fmoduleinfo'?
gcc: error: x86_64-unknown-linux-gnu: No such file or directory
gcc: error: unrecognized command-line option '-target'
gcc: error: unrecognized command-line option '-fblocks'
gcc: error: unrecognized command-line option '-fmodules'; did you mean '-fmoduleinfo'?
gcc: error: x86_64-unknown-linux-gnu: No such file or directory
gcc: error: unrecognized command-line option '-target'
gcc: error: unrecognized command-line option '-fblocks'
gcc: error: x86_64-unknown-linux-gnu: No such file or directory
gcc: error: unrecognized command-line option '-target'
gcc: error: unrecognized command-line option '-fblocks'
gcc: error: unrecognized command-line option '-fmodules'; did you mean '-fmoduleinfo'?
gcc: error: unrecognized command-line option '-fmodules'; did you mean '-fmoduleinfo'?
gcc: error: x86_64-unknown-linux-gnu: No such file or directory
gcc: error: unrecognized command-line option '-target'
gcc: error: unrecognized command-line option '-fblocks'
gcc: error: unrecognized command-line option '-fmodules'; did you mean '-fmoduleinfo'?
gcc: error: unrecognized command-line option '-fmodule-name=CYaml'
gcc: error: unrecognized command-line option '-fmodules-cache-path=/home/taku0/opt/toolbox/.build/x86_64-unknown-linux-gnu/release/ModuleCache'
gcc: error: unrecognized command-line option '-fmodule-name=CYaml'
gcc: error: unrecognized command-line option '-fmodules-cache-path=/home/taku0/opt/toolbox/.build/x86_64-unknown-linux-gnu/release/ModuleCache'
gcc: error: unrecognized command-line option '-fmodule-name=CNIOLinux'
gcc: error: unrecognized command-line option '-fmodules-cache-path=/home/taku0/opt/toolbox/.build/x86_64-unknown-linux-gnu/release/ModuleCache'
gcc: error: unrecognized command-line option '-fmodule-name=CNIODarwin'
gcc: error: unrecognized command-line option '-fmodules-cache-path=/home/taku0/opt/toolbox/.build/x86_64-unknown-linux-gnu/release/ModuleCache'
[0/15] Compiling c-atomics.c
Swift/ErrorType.swift:200: Fatal error: Error raised at top level: build.ShellError(terminationStatus: 1)
Current stack trace:
0    libswiftCore.so                    0x00007fb1de3b3410 swift_reportError + 50
1    libswiftCore.so                    0x00007fb1de428890 _swift_stdlib_reportFatalErrorInFile + 112
2    libswiftCore.so                    0x00007fb1de110e40 _assertionFailure(_:_:file:line:flags:) + 1329
3    libswiftCore.so                    0x00007fb1de1800a0 swift_errorInMain + 1075
4    build                              0x0000560b190db4ab <unavailable> + 9387
5    libc.so.6                          0x00007fb1ddba36b0 __libc_start_main + 208
6    build                              0x0000560b190db20a <unavailable> + 8714
make: *** [Makefile:5: build] Illegal instruction (core dumped)
make: *** Deleting file 'build'
```
In my previous comment, Clang 7.1.0 was used.
