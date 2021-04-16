From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [20.09] chromium: 89.0.4389.128 -> 90.0.4430.85
Date: Fri, 16 Apr 2021 10:47:05 +0000
Message-ID: <119551.c821089843@nixpkgs.nixlore.dev>
In-Reply-To: <119551@nixpkgs.nixlore.dev>
References: <119551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119551#issuecomment-821089843
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, build fails:
```
[18321/46826] LINK ./character_data_generatorhared_typemap_traits.aKmedia_controls_resources.stamp.stampstamppl.o:default)gyroscope.o
FAILED: character_data_generator
python "../../build/toolchain/gcc_link_wrapper.py" --output="./character_data_generator" -- clang++ -fuse-ld=lld -Wl,--fatal-warnings -Wl,--build-id=sha1 -fPIC -Wl,-z,noexecstack -Wl,-z,relro -Wl,-z,now -Wl,-z,defs -Wl,--as-needed -Wl,--icf=all -Wl,--color-diagnostics -Wl,-mllvm,-instcombine-lower-dbg-declare=0 -flto=thin -Wl,--thinlto-jobs=all -Wl,--thinlto-cache-dir=thinlto-cache -Wl,--thinlto-cache-policy,cache_size=10\%:cache_size_bytes=40g:cache_size_files=100000 -Wl,-mllvm,-import-instr-limit=5 -fwhole-program-vtables -Wl,--no-call-graph-profile-sort -m64 -Wl,-O2 -Wl,--gc-sections -rdynamic -nostdlib++ -Wl,--lto-O0 -fsanitize=cfi-vcall -fsanitize=cfi-icall -pie -Wl,--disable-new-dtags -L/nix/store/ai5054xzilz0q285c0ldabmkvhyyl6yq-glib-2.64.6/lib -o "./character_data_generator" -Wl,--start-group @"./character_data_generator.rsp"  -Wl,--end-group  -ldl -lpthread -lrt -lgmodule-2.0 -lgobject-2.0 -lgthread-2.0 -lglib-2.0 -latomic -lz
ld.lld: error: unable to find library -latomic
clang-12: error: linker command failed with exit code 1 (use -v to see invocation)
[18324/46826] CXX obj/third_party/perfetto/protos/perfetto/trace/chrome/minimal_complete_lite/chrome_trace_packet.pb.o
ninja: build stopped: subcommand failed.
```

Not sure which change we're missing (should be something unrelated to Chromium) - help would be welcome.
