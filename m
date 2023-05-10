From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium maintenance
Date: Wed, 10 May 2023 22:23:57 +0000
Message-ID: <213862.c1542887001@nixpkgs.nixlore.dev>
In-Reply-To: <213862@nixpkgs.nixlore.dev>
References: <213862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213862#issuecomment-1542887001
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that issue is luckily trivial to fix but I expected additional issues so I didn't commit the fix right away. But I've included it in https://github.com/NixOS/nixpkgs/pull/229995/commits/5267a346192e88f46e60798330869e9f0f714f6d now.

Anyway, unfortunately it's worse than I thought as it looks like the build scripts aren't compatible with LLVM 16 anymore and LLVM 17 definitely won't be out when M114 releases. I guess we'll have to patch the source code or rather build scripts (either by reverting the commit that introduced the problematic changes (preferred, if it's a dedicated commit) or by writing a custom patch.

I'm getting the following error now:
```
patchPhase completed in 34 seconds
configuring
Done. Made 17938 targets from 3224 files in 8763ms
building
ninja: Entering directory `out/Release'
[854/2934] LINK ./protocparty/perfetto/gn/protoc_lib.stampKk.osion_utils_portable.oorter_module.o.oK
FAILED: protoc
"python3" "../../build/toolchain/gcc_link_wrapper.py" --output="./protoc" -- clang++ -fuse-ld=lld -Wl,--fatal-warnings -Wl,--build-id=sha1 -fPIC -Wl,-z,noexecstack -Wl,-z,relro -Wl,-z,now -Wl,--icf=all -Wl,--color-diagnostics -Wl,-mllvm,-instcombine-lower-dbg-declare=0 -flto=thin -Wl,--thinlto-jobs=all -Wl,--thinlto-cache-dir=thinlto-cache -Wl,--thinlto-cache-policy=cache_size=10\%:cache_size_bytes=40g:cache_size_files=100000 -Wl,-mllvm,-import-instr-limit=30 -Wl,-mllvm,-disable-auto-upgrade-debug-info -fwhole-program-vtables -Wl,--undefined-version -Wl,--no-call-graph-profile-sort -m64 -no-canonical-prefixes -Wl,-O2 -Wl,--gc-sections -rdynamic -Wl,-z,defs -Wl,--as-needed -nostdlib++ -Wl,--lto-O0 -fsanitize=cfi-vcall -fsanitize=cfi-icall -pie -Wl,--disable-new-dtags -o "./protoc" -Wl,--start-group @"./protoc.rsp"  -Wl,--end-group  -ldl -lpthread -lrt
ld.lld: error: -mllvm: ld.lld: Unknown command line argument '-disable-auto-upgrade-debug-info'.  Try: '/nix/store/bx494s1r30zwa7zdsyg72sjryy0k0pyg-llvm-binutils-16.0.1/bin/ld.lld --help'
ld.lld: Did you mean '--disable-auto-paired-vec-st'?
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
[857/2934] CXX obj/v8/v8_bigint/div-burnikel.o
ninja: build stopped: subcommand failed.
note: keeping build directory '/tmp/nix-build-chromium-unwrapped-114.0.5735.16.drv-0'
error: builder for '/nix/store/krrwbfk0zkrf3jnfwabb5d35845prxga-chromium-unwrapped-114.0.5735.16.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/2y9spz2hyvymrdidlv1w7f4zjag2f0zv-chromium-beta-114.0.5735.16.drv' failed to build
```

Does someone have the time and motivation to investigate? Maybe there's already an upstream "bug" report with useful information/discussion or patches from other packagers.
