From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: v8 fails to build on darwin
Date: Tue, 08 Feb 2022 05:21:13 +0000
Message-ID: <158076.c1032225141@nixpkgs.nixlore.dev>
In-Reply-To: <158076@nixpkgs.nixlore.dev>
References: <158076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158076#issuecomment-1032225141
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the actual step is:
> 
> ```
> [274/3262] LINK default/bytecode_builtins_list_generator
> FAILED: default/bytecode_builtins_list_generator
> python3 "../../build/toolchain/gcc_link_wrapper.py" --output="default/bytecode_builtins_list_generator" -- clang++ -fuse-ld=lld -Wl,-fatal_warnings -Wl,--color-diagnostics -stdlib=libc++ -arch x86_64 -no-canonical-prefixes -isysroot ../../../../../../nix/store/dv68n128pgabr15ys9gs4gmakra2n333-xcodebuild-0.1.2-pre/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk -mmacosx-version-min=10.11.0 -Wl,-ObjC -Wl,-dead_strip -o "default/bytecode_builtins_list_generator"  @"default/bytecode_builtins_list_generator.rsp"
> clang++: error: invalid linker name in argument '-fuse-ld=lld'
> ```

This does look like bazel.

> 
> I'm pointing the `clang_base_path` at `symlinkJoin { name= "llvmCcAndBintools"; paths = [ stdenv.cc llvm lld ]; }` and that includes `clang`, `clang++`, `llvm-ar`, `lld` so in theory all the needed parts - listing it in nix/store confirms. (it's in nativeBuildInputs too)
> 

I was assuming that clang itself is getting called by an absolute path $clang_base_path/bin/clang++, but clang++ itself doesn't know about $clang_base_path, it can only lookup executables in $PATH.
