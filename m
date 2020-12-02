From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel-watcher: 0.13.1 -> 0.14.0
Date: Wed, 02 Dec 2020 18:23:01 +0000
Message-ID: <105669.c737409933@nixpkgs.nixlore.dev>
In-Reply-To: <105669@nixpkgs.nixlore.dev>
References: <105669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105669#issuecomment-737409933
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The error is just caused by bazel being unable to bind to some port...

That won't work in darwin sandbox.

Now I got:

```
nix/store/1q4kvvbhxvk4ifgvj46j6y8qvah14phx-compiler-rt-6.0.1/lib -Wl,-F/nix/store/nzq9n9sm12l4fbj72pplbf9973mi32s1-apple-framework-CoreFoundation/Library/Frameworks -Wl,-F/nix/store/cw1mgrsnsf9hkyjgw93sbh54vf3wyfis-apple-framework-CoreServices/Library/Frameworks -Wl,-F/nix/store/ywz5rrvzsvzb0w9d4xficnlbdys9wwd6-apple-framework-Foundation/Library/Frameworks -Wl,-S -undefined dynamic_lookup -headerpad_max_install_names -lstdc++ -lm)                                                                                                                                  Execution platform: //:default_host_platform                                                                                                                                                [396 / 456] 3 actions, 2 running                                                                                                                                                                @com_google_protobuf//:protobuf; 10s local                                                                                                                                                  Linking external/com_google_protobuf/protoc [for host]; 0s local                                                                                                                            [Sched] Linking third_party/nanopb/libnanopb.a                                                                                                                                          0  0x10d868a51  __assert_rtn + 129                                                                                                                                                          1  0x10da41444  ld::passes::stubs::x86_64::classic::LazyPointerAtom::LazyPointerAtom(ld::passes::stubs::Pass&, ld::Atom const&, bool, bool) + 420                                           2  0x10da3ec6a  ld::passes::stubs::Pass::makeStub(ld::Atom const&, bool) + 2762                                                                                                             3  0x10da3fc5f  ld::passes::stubs::Pass::process(ld::Internal&) + 2511                                                                                                                      4  0x10da402c0  ld::passes::stubs::doPass(Options const&, ld::Internal&) + 128                                                                                                              5  0x10d869ff4  main + 1860                                                                                                                                                                 6  0x7fff6c28fcc9  start + 1                                                                                                                                                                A linker snapshot was created at:                                                                                                                                                                   /tmp/cpp_plugin-2020-11-02-181954.ld-snapshot
ld: Assertion failed: (targetAtom != NULL), function Fixup, file ../../../../ld64/src/ld/ld.hpp, line 776.
clang-6.0: error: linker command failed with exit code 1 (use -v to see invocation)
[396 / 456] 3 actions, 2 running
    @com_google_protobuf//:protobuf; 10s local
    Linking external/com_google_protobuf/protoc [for host]; 0s local
    [Sched] Linking third_party/nanopb/libnanopb.a
Target //src:bazel_nojdk failed to build
[399 / 456] checking cached actions
ERROR: /private/tmp/nix-build-bazel-3.3.1.drv-0/bazel_src/src/main/protobuf/BUILD:202:16 Linking of rule '//third_party/grpc:cpp_plugin' failed (Exit 1): cc_wrapper.sh failed: error executing command
```

We should probably just mark it broken on darwin.
