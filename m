From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryptopp: 8.2.0 -> 8.4.0
Date: Sat, 23 Jan 2021 00:20:44 +0000
Message-ID: <110555.c765796465@nixpkgs.nixlore.dev>
In-Reply-To: <110555@nixpkgs.nixlore.dev>
References: <110555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110555#issuecomment-765796465
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build of dependent package `scylladb` seems to fail, it does not look like this is caused by this upgrade.

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.plasma-vault
- ring-daemon

  1 package failed to build:

- scylladb

  10 packages built:

- amule
- amuleDaemon
- amuleGui
- cryfs
- cryptopp
- plasma-vault (libsForQt5.plasma-vault)
- libsForQt514.plasma-vault
- megacmd
- megasync
- rockbox_utility
```
builder for '/nix/store/j5fwyrn4nahjw7wgqwhdqdpybjncsgmf-scylladb-3.0.5.drv' failed with exit code 1; last 10 log lines:
  [67/69] CXX build/release/core/reactor.o
  [68/69] AR build/release/libseastar.a
  [69/69] LINK build/release/apps/iotune/iotune
  FAILED: build/release/apps/iotune/iotune 
  g++  -O2 -O3 --param inline-unit-growth=300 -I/build/scylla-403f66e/seastar/build/release/gen -I/build/scylla-403f66e/seastar/build/release/c-ares -Lbuild/release -Lbuild/release/fmt/fmt -g -Wl,--no-as-needed   -fvisibility=hidden  -pthread  -o build/release/apps/iotune/iotune build/release/apps/iotune/iotune.o build/release/core/reactor.o build/release/core/alien.o build/release/core/execution_stage.o build/release/core/systemwide_memory_barrier.o build/release/core/fstream.o build/release/core/posix.o build/release/core/memory.o build/release/core/resource.o build/release/core/scollectd.o build/release/core/metrics.o build/release/core/app-template.o build/release/core/thread.o build/release/core/dpdk_rte.o build/release/core/fsqual.o build/release/core/linux-aio.o build/release/util/conversions.o build/release/util/program-options.o build/release/util/log.o build/release/util/backtrace.o build/release/util/alloc_failure_injector.o build/release/net/packet.o build/release/net/posix-stack.o build/release/net/net.o build/release/net/stack.o build/release/net/inet_address.o build/release/rpc/rpc.o build/release/rpc/lz4_compressor.o build/release/core/exception_hacks.o build/release/core/future-util.o -lboost_program_options -lboost_system -lboost_filesystem -lstdc++ -lm -lstdc++fs -lboost_thread -lcryptopp -lrt -lgnutls -lgnutlsxx -llz4 -lprotobuf -ldl -lgcc_s -latomic  -lyaml-cpp -lcares-seastar -lfmt  
  /nix/store/wcz8lsibkw2nikdb0bjl22p75lfwahzr-binutils-2.35.1/bin/ld: /nix/store/i5fb1l0nal2y3wqs1y8shinsizwk38x2-libyaml-cpp-0.6.3/lib/libyaml-cpp.so: undefined reference to `std::__cxx11::basic_stringstream<char, std::char_traits<char>, std::allocator<char> >::basic_stringstream()@GLIBCXX_3.4.26'
  /nix/store/wcz8lsibkw2nikdb0bjl22p75lfwahzr-binutils-2.35.1/bin/ld: /nix/store/gyfj5zxp1iymjmvmcxaf49hl6srplv0p-boost-1.69.0/lib/libboost_thread.so: undefined reference to `std::__cxx11::basic_ostringstream<char, std::char_traits<char>, std::allocator<char> >::basic_ostringstream()@GLIBCXX_3.4.26'
  collect2: error: ld returned 1 exit status
  ninja: build stopped: subcommand failed.
  ninja: build stopped: subcommand failed.
```
It looks like the issue is caused by a change in `Boost` which is unrelated to this change as far as I can see. Should we mark the `scylladb` package as broken?
