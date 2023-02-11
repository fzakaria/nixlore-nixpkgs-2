From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: 10.2.2 -> 10.2.3
Date: Sat, 11 Feb 2023 16:47:51 +0000
Message-ID: <215597.c1426820624@nixpkgs.nixlore.dev>
In-Reply-To: <215597@nixpkgs.nixlore.dev>
References: <215597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215597#issuecomment-1426820624
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `> Task :Decompiler:compileSleighMac_arm_64ExecutableSleighCpp FAILED`

Well that's fun. It's trying to build the arm64 version of the binaries, and failing when importing headers, like:

```
In file included from /private/tmp/nix-build-ghidra-10.2.3.drv-0/source/Ghidra/Features/Decompiler/src/decompile/cpp/types.h:22:
In file included from /nix/store/8p1kax7r4mljm5zc7q2z775qp0pp82c4-libcxx-11.1.0-dev/include/c++/v1/cstdint:144:
In file included from /nix/store/8p1kax7r4mljm5zc7q2z775qp0pp82c4-libcxx-11.1.0-dev/include/c++/v1/stdint.h:123:
In file included from /nix/store/ifsryrawz48d3g4am68kcm8mf0xy6i5j-clang-11.1.0-lib/lib/clang/11.1.0/include/stdint.h:52:
In file included from /nix/store/xma9cryla3v8gmsmjjgcsh6wy3nd2r7b-Libsystem-1238.60.2/include/stdint.h:52:
In file included from /nix/store/xma9cryla3v8gmsmjjgcsh6wy3nd2r7b-Libsystem-1238.60.2/include/sys/_types.h:32:
/nix/store/xma9cryla3v8gmsmjjgcsh6wy3nd2r7b-Libsystem-1238.60.2/include/sys/cdefs.h:761:2: error: Unsupported architecture
#error Unsupported architecture
```

or

```
In file included from /private/tmp/nix-build-ghidra-10.2.3.drv-0/source/Ghidra/Features/Decompiler/src/decompile/cpp/types.h:22:
In file included from /nix/store/8p1kax7r4mljm5zc7q2z775qp0pp82c4-libcxx-11.1.0-dev/include/c++/v1/cstdint:144:
In file included from /nix/store/8p1kax7r4mljm5zc7q2z775qp0pp82c4-libcxx-11.1.0-dev/include/c++/v1/stdint.h:123:
In file included from /nix/store/ifsryrawz48d3g4am68kcm8mf0xy6i5j-clang-11.1.0-lib/lib/clang/11.1.0/include/stdint.h:52:
In file included from /nix/store/xma9cryla3v8gmsmjjgcsh6wy3nd2r7b-Libsystem-1238.60.2/include/stdint.h:52:
/nix/store/xma9cryla3v8gmsmjjgcsh6wy3nd2r7b-Libsystem-1238.60.2/include/sys/_types.h:55:9: error: unknown type name '__int64_t'
typedef __int64_t       __darwin_blkcnt_t;      /* total blocks */
        ^
```

Maybe I need a newer version of the SDK?
