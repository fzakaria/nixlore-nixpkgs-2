From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [21.11] python3Packages.tensorflow: 2.4.2 -> 2.4.4
Date: Mon, 20 Dec 2021 00:10:53 +0000
Message-ID: <150729.c997489737@nixpkgs.nixlore.dev>
In-Reply-To: <150729@nixpkgs.nixlore.dev>
References: <150729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150729#issuecomment-997489737
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bugfix may require some extra patching
```
tensorflow/core/distributed_runtime/tensor_coding.cc:85:39: error: too many arguments to function call, expected single argument 'total_bytes_limit', have 2 arguments
    input.SetTotalBytesLimit(INT_MAX, INT_MAX);  // Unlimited
    ~~~~~~~~~~~~~~~~~~~~~~~~          ^~~~~~~
/nix/store/gi4birnm1fb1ndq04qhzk5zam23za82j-clang-wrapper-7.1.0/resource-root/include/limits.h:62:19: note: expanded from macro 'INT_MAX'
#define INT_MAX   __INT_MAX__
                  ^~~~~~~~~~~
<built-in>:76:21: note: expanded from here
#define __INT_MAX__ 2147483647
                    ^~~~~~~~~~
/nix/store/209sqr8p9xivgwdgmxycipns5vy9p0ys-protobuf-3.19.0/include/google/protobuf/io/coded_stream.h:406:3: note: 'SetTotalBytesLimit' declared here
  void SetTotalBytesLimit(int total_bytes_limit);
  ^
tensorflow/core/distributed_runtime/tensor_coding.cc:221:37: error: too many arguments to function call, expected single argument 'total_bytes_limit', have 2 arguments
  input.SetTotalBytesLimit(INT_MAX, INT_MAX);  // Unlimited
  ~~~~~~~~~~~~~~~~~~~~~~~~          ^~~~~~~
/nix/store/gi4birnm1fb1ndq04qhzk5zam23za82j-clang-wrapper-7.1.0/resource-root/include/limits.h:62:19: note: expanded from macro 'INT_MAX'
#define INT_MAX   __INT_MAX__
                  ^~~~~~~~~~~
<built-in>:76:21: note: expanded from here
#define __INT_MAX__ 2147483647
                    ^~~~~~~~~~
/nix/store/209sqr8p9xivgwdgmxycipns5vy9p0ys-protobuf-3.19.0/include/google/protobuf/io/coded_stream.h:406:3: note: 'SetTotalBytesLimit' declared here
  void SetTotalBytesLimit(int total_bytes_limit);
  ^
2 errors generated.
```
