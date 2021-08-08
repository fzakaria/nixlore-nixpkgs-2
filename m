From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: 5.1.1 -> 5.4.2
Date: Sun, 08 Aug 2021 09:00:26 +0000
Message-ID: <132325.c894766066@nixpkgs.nixlore.dev>
In-Reply-To: <132325@nixpkgs.nixlore.dev>
References: <132325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132325#issuecomment-894766066
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could not build [Vapor](https://docs.vapor.codes/4.0/install/linux/). I'm not sure this is either a problem of Vapor or Swift.

log
```
[nix-shell:~/opt]$ git clone --depth 1 https://github.com/vapor/toolbox.git        
Cloning into 'toolbox'...
remote: Enumerating objects: 52, done.
remote: Counting objects: 100% (52/52), done.
remote: Compressing objects: 100% (48/48), done.
remote: Total 52 (delta 1), reused 22 (delta 0), pack-reused 0
Receiving objects: 100% (52/52), 26.31 KiB | 8.77 MiB/s, done.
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
Cloning https://github.com/jpsim/Yams.git
Resolving https://github.com/jpsim/Yams.git at 2.0.0
Cloning https://github.com/vapor/console-kit.git
Resolving https://github.com/vapor/console-kit.git at 4.2.6
Cloning https://github.com/tanner0101/mustache.git
Resolving https://github.com/tanner0101/mustache.git at 0.1.1
Cloning https://github.com/apple/swift-nio.git
Resolving https://github.com/apple/swift-nio.git at 2.31.1
/home/taku0/opt/toolbox/.build/checkouts/Yams: warning: /nix/store/hy3lz2vfv9qq2v5jz9nzlx6mmiaq79rj-binutils-2.35.1/bin/ld.gold: warning: /nix/store/cvr0kjg2q7z2wwhjblx6c73rv422k8cm-glibc-2.33-47/lib/../lib64/Scrt1.o: unknown program property type 0xc0008002 in .note.gnu.property section
/home/taku0/opt/toolbox/.build/checkouts/mustache: warning: /nix/store/hy3lz2vfv9qq2v5jz9nzlx6mmiaq79rj-binutils-2.35.1/bin/ld.gold: warning: /nix/store/cvr0kjg2q7z2wwhjblx6c73rv422k8cm-glibc-2.33-47/lib/../lib64/Scrt1.o: unknown program property type 0xc0008002 in .note.gnu.property section
/home/taku0/opt/toolbox/.build/checkouts/console-kit: warning: /nix/store/hy3lz2vfv9qq2v5jz9nzlx6mmiaq79rj-binutils-2.35.1/bin/ld.gold: warning: /nix/store/cvr0kjg2q7z2wwhjblx6c73rv422k8cm-glibc-2.33-47/lib/../lib64/Scrt1.o: unknown program property type 0xc0008002 in .note.gnu.property section
/home/taku0/opt/toolbox/.build/checkouts/swift-nio: warning: /nix/store/hy3lz2vfv9qq2v5jz9nzlx6mmiaq79rj-binutils-2.35.1/bin/ld.gold: warning: /nix/store/cvr0kjg2q7z2wwhjblx6c73rv422k8cm-glibc-2.33-47/lib/../lib64/Scrt1.o: unknown program property type 0xc0008002 in .note.gnu.property section
/home/taku0/opt/toolbox/.build/checkouts/swift-log: warning: /nix/store/hy3lz2vfv9qq2v5jz9nzlx6mmiaq79rj-binutils-2.35.1/bin/ld.gold: warning: /nix/store/cvr0kjg2q7z2wwhjblx6c73rv422k8cm-glibc-2.33-47/lib/../lib64/Scrt1.o: unknown program property type 0xc0008002 in .note.gnu.property section
gcc: error: x86_64-unknown-linux-gnu: No such file or directory
gcc: error: x86_64-unknown-linux-gnu: No such file or directory
gcc: error: unrecognized command-line option '-target'
gcc: error: x86_64-unknown-linux-gnu: No such file or directory
gcc: error: unrecognized command-line option '-target'
gcc: error: unrecognized command-line option '-fblocks'
gcc: error: unrecognized command-line option '-target'
gcc: error: unrecognized command-line option '-fblocks'
gcc: error: unrecognized command-line option '-fblocks'
gcc: error: unrecognized command-line option '-fmodules'; did you mean '-fmoduleinfo'?
gcc: error: unrecognized command-line option '-fmodules'; did you mean '-fmoduleinfo'?
gcc: error: unrecognized command-line option '-fmodules'; did you mean '-fmoduleinfo'?
gcc: error: x86_64-unknown-linux-gnu: No such file or directory
gcc: error: unrecognized command-line option '-target'
gcc: error: unrecognized command-line option '-fblocks'
gcc: error: unrecognized command-line option '-fmodules'; did you mean '-fmoduleinfo'?
gcc: error: x86_64-unknown-linux-gnu: No such file or directory
gcc: error: unrecognized command-line option '-target'
gcc: error: unrecognized command-line option '-fblocks'
gcc: error: unrecognized command-line option '-fmodules'; did you mean '-fmoduleinfo'?
gcc: error: x86_64-unknown-linux-gnu: No such file or directory
gcc: error: unrecognized command-line option '-target'
gcc: error: unrecognized command-line option '-fblocks'
gcc: error: unrecognized command-line option '-fmodules'; did you mean '-fmoduleinfo'?
gcc: error: x86_64-unknown-linux-gnu: No such file or directory
gcc: error: unrecognized command-line option '-target'
gcc: error: unrecognized command-line option '-fblocks'
gcc: error: unrecognized command-line option '-fmodules'; did you mean '-fmoduleinfo'?
gcc: error: unrecognized command-line option '-fmodule-name=CNIOWindows'
gcc: error: unrecognized command-line option '-fmodules-cache-path=/home/taku0/opt/toolbox/.build/x86_64-unknown-linux-gnu/release/ModuleCache'
gcc: error: unrecognized command-line option '-fmodule-name=CYaml'
gcc: error: unrecognized command-line option '-fmodule-name=CYaml'
gcc: error: unrecognized command-line option '-fmodule-name=CYaml'
gcc: error: unrecognized command-line option '-fmodules-cache-path=/home/taku0/opt/toolbox/.build/x86_64-unknown-linux-gnu/release/ModuleCache'
gcc: error: unrecognized command-line option '-fmodules-cache-path=/home/taku0/opt/toolbox/.build/x86_64-unknown-linux-gnu/release/ModuleCache'
gcc: error: unrecognized command-line option '-fmodules-cache-path=/home/taku0/opt/toolbox/.build/x86_64-unknown-linux-gnu/release/ModuleCache'
gcc: error: unrecognized command-line option '-fmodule-name=CYaml'
gcc: error: unrecognized command-line option '-fmodules-cache-path=/home/taku0/opt/toolbox/.build/x86_64-unknown-linux-gnu/release/ModuleCache'
gcc: error: unrecognized command-line option '-fmodule-name=CYaml'
gcc: error: unrecognized command-line option '-fmodules-cache-path=/home/taku0/opt/toolbox/.build/x86_64-unknown-linux-gnu/release/ModuleCache'
gcc: error: unrecognized command-line option '-fmodule-name=CNIOAtomics'
gcc: error: unrecognized command-line option '-fmodules-cache-path=/home/taku0/opt/toolbox/.build/x86_64-unknown-linux-gnu/release/ModuleCache'
gcc: error: x86_64-unknown-linux-gnu: No such file or directory
gcc: error: unrecognized command-line option '-target'
gcc: error: unrecognized command-line option '-fblocks'
gcc: error: unrecognized command-line option '-fmodules'; did you mean '-fmoduleinfo'?
gcc: error: unrecognized command-line option '-fmodule-name=CYaml'
[0/15] Compiling reader.c
Swift/ErrorType.swift:200: Fatal error: Error raised at top level: build.ShellError(terminationStatus: 1)
Current stack trace:
0    libswiftCore.so                    0x00007f268beaf410 swift_reportError + 50
1    libswiftCore.so                    0x00007f268bf24890 _swift_stdlib_reportFatalErrorInFile + 112
2    libswiftCore.so                    0x00007f268bc0ce40 _assertionFailure(_:_:file:line:flags:) + 1329
3    libswiftCore.so                    0x00007f268bc7c0a0 swift_errorInMain + 1075
4    build                              0x00005600ad0f643b <unavailable> + 9275
5    libc.so.6                          0x00007f268b69f6b0 __libc_start_main + 208
6    build                              0x00005600ad0f619a <unavailable> + 8602
make: *** [Makefile:5: build] Illegal instruction (core dumped)
make: *** Deleting file 'build'
```
