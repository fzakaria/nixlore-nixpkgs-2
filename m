From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dm-tree: fix gcc11 build due to abseil-cpp version mismatch
Date: Wed, 20 Apr 2022 18:48:58 +0000
Message-ID: <169463.c1104335827@nixpkgs.nixlore.dev>
In-Reply-To: <169463@nixpkgs.nixlore.dev>
References: <169463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169463#issuecomment-1104335827
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still plenty of failures, but getting dm-tree to build is strictly an improvement.

Note also that bazel3 is failing due to what look to be more gcc11 issues. Let's address those in a followup PR. Failures:
```
^M^M^M^M^M^M^M^M^MERROR: /build/bazel_fsttz2RB/out/external/bazel_tools/third_party/ijar/BUILD:47:11: C++ compilat>
  (cd /build/bazel_fsttz2RB/out/execroot/io_bazel && \
  exec env - \
    PATH=/nix/store/zfxgkxh7n81wxc38yl9c0sl6165dd3ai-zip-3.0/bin:/nix/store/hym1n0ygqp9wcm7pxn4sfrql3fg7xa09-pytho>
    PWD=/proc/self/cwd \
  /nix/store/58pwclg9yr437h0pfgrnbd0jis8fqasd-gcc-wrapper-11.2.0/bin/gcc -U_FORTIFY_SOURCE -fstack-protector -Wall>
Execution platform: //:default_host_platform
^M^M^M^M^M^M^M^M^MIn file included from external/bazel_tools/third_party/ijar/zlib_client.cc:20:
external/bazel_tools/third_party/ijar/zlib_client.h:64:46: error: 'numeric_limits' is not a member of 'std'
   64 |   static const size_t MAX_BUFFER_SIZE = std::numeric_limits<int32_t>::max();
      |                                              ^~~~~~~~~~~~~~
external/bazel_tools/third_party/ijar/zlib_client.h:64:68: error: expected primary-expression before '>' token
   64 |   static const size_t MAX_BUFFER_SIZE = std::numeric_limits<int32_t>::max();
      |                                                                    ^
external/bazel_tools/third_party/ijar/zlib_client.h:64:71: error: '::max' has not been declared; did you mean 'std>
   64 |   static const size_t MAX_BUFFER_SIZE = std::numeric_limits<int32_t>::max();
      |                                                                       ^~~
      |                                                                       std::max
In file included from /nix/store/19xbyxc31snlk60cil7cx6l4xw126ids-gcc-11.2.0/lib/gcc/x86_64-unknown-linux-gnu/11.2>
                 from external/bazel_tools/third_party/ijar/zlib_client.cc:16:
/nix/store/19xbyxc31snlk60cil7cx6l4xw126ids-gcc-11.2.0/lib/gcc/x86_64-unknown-linux-gnu/11.2.0/../../../../include>
 3467 |     max(initializer_list<_Tp> __l, _Compare __comp)
      |     ^~~
```
