From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: v8 fails to build on darwin
Date: Fri, 11 Feb 2022 12:04:07 +0000
Message-ID: <158076.c1036146135@nixpkgs.nixlore.dev>
In-Reply-To: <158076@nixpkgs.nixlore.dev>
References: <158076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158076#issuecomment-1036146135
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No resolution yet, but some more info for future reference. After updating nix unstable and rebuilding things from scratch, I get more explicit warnings/errors:
```
[437/3262] LINK default/bytecode_builtins_list_generator
FAILED: default/bytecode_builtins_list_generator
python3 "../../build/toolchain/gcc_link_wrapper.py" --output="default/bytecode_builtins_list_generator" -- clang++ -fuse-ld=lld -Wl,-fatal_warnings -Wl,--color-diagnostics -stdlib=libc++ -arch x86_64 -no-canonical-prefixes -isysroot ../../../../../../nix/store/dv68n128pgabr15ys9gs4gmakra2n333-xcodebuild-0.1.2-pre/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk -mmacosx-version-min=10.11.0 -Wl,-ObjC -Wl,-dead_strip -o "default/bytecode_builtins_list_generator"  @"default/bytecode_builtins_list_generator.rsp"
ld64.lld: warning: ignoring unknown argument: -platform_version
ld64.lld: warning: ignoring unknown argument: -no_uuid
ld64.lld: warning: ignoring unknown argument: -fatal_warnings
ld64.lld: warning: ignoring unknown argument: --color-diagnostics
ld64.lld: warning: ignoring unknown argument: -ObjC
ld64.lld: warning: -sdk_version is required when emitting min version load command.  Setting sdk version to match provided min version
Cannot open macos: No such file or directory
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
```
so clang++ is found and lld is found now as well. Not a common issue, there's only one reference at https://www.reddit.com/r/rust/comments/kypi0l/what_is_the_current_way_to_link_with_lld_on_macos/
