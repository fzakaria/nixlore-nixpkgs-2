From: "FranciscoKurpiel" <FranciscoKurpiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go test broken, cannot find crt1.o and crti.o
Date: Mon, 19 Dec 2022 22:40:28 +0000
Message-ID: <115205.c1358504436@nixpkgs.nixlore.dev>
In-Reply-To: <115205@nixpkgs.nixlore.dev>
References: <115205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115205#issuecomment-1358504436
X-GitHub-Login: FranciscoKurpiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Howdy from the far future. I'm hitting this problem with nixos + bazel + go test. The race detector from go can only run with cgo enabled, and it looks broken to me. I can build with _pure_ (eg: no cgo). Did everyone jump ship or maybe solved the issue in a way that is quick to post and will also solve my particular problem?

shell.nix:
```nix
# vim: set expandtab sw=2 ts=2:
{ pkgs ? import <nixpkgs> {} }:
(pkgs.buildFHSUserEnv {
  name = "bazel-build";
  targetPkgs = pkgs: [
    pkgs.bazel_6
    pkgs.jdk11
    pkgs.gcc
    pkgs.stdenv.cc.cc.lib
    pkgs.glibc
    pkgs.zlib
  ];
}).env
```
BUILD.bazel
```bazel
go_test(                                                                        
    name = "httpserver_test",                                                   
    timeout = "short",                                                          
    srcs = ["server_test.go"],                                                  
    race = "on",                                                                
    deps = [                                                                    
        ":httpserver",                                                          
        # tons of other references                 
    ],                                                                          
)
```
The code of the test itself doesn' t matter, it can even be an empty test, but it fails with:
```
➜  events3 git:(nix) ✗nix-shell
bazel-build-chrootenv:xyko@nixguldukat:~/git/events3$ bazel test //collector/internal/httpserver:httpserver_test
INFO: Invocation ID: 720f8560-2f77-4ab2-9bc4-67670584f8b0
INFO: Analyzed target //collector/internal/httpserver:httpserver_test (0 packages loaded, 0 targets configured).
INFO: Found 1 test target...
ERROR: /home/xyko/git/events3/collector/internal/httpserver/BUILD.bazel:29:8: GoLink collector/internal/httpserver/httpserver_test_/httpserver_test failed: (Exit 1): builder failed: error executing command (from target //collector/internal/httpserver:httpserver_test) bazel-out/k8-opt-exec-2B5CBBC6/bin/external/go1.19/builder '-param=bazel-out/k8-fastbuild/bin/collector/internal/httpserver/httpserver_test_/httpserver_test-0.params' -- -extld /usr/bin/gcc -race ... (remaining 9 arguments skipped)

Use --sandbox_debug to see verbose messages from the sandbox and retain the sandbox build root for debugging
external/go1.19/pkg/tool/linux_amd64/link: running /usr/bin/gcc failed: exit status 1
/nix/store/039g378vc3pc3dvi9dzdlrd0i4q93qwf-binutils-2.39/bin/ld: cannot find crt1.o: No such file or directory
/nix/store/039g378vc3pc3dvi9dzdlrd0i4q93qwf-binutils-2.39/bin/ld: cannot find crti.o: No such file or directory
collect2: error: ld returned 1 exit status

link: error running subcommand external/go1.19/pkg/tool/linux_amd64/link: exit status 2
Target //collector/internal/httpserver:httpserver_test failed to build
Use --verbose_failures to see the command lines of failed build steps.
INFO: Elapsed time: 1.169s, Critical Path: 0.92s
INFO: 2 processes: 2 internal.
FAILED: Build did NOT complete successfully
//collector/internal/httpserver:httpserver_test                 FAILED TO BUILD

FAILED: Build did NOT complete successfully
```
