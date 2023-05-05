From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtest: 1.12.1 -> 1.13.0
Date: Fri, 05 May 2023 23:12:32 +0000
Message-ID: <228209.c1536888736@nixpkgs.nixlore.dev>
In-Reply-To: <228209@nixpkgs.nixlore.dev>
References: <228209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228209#issuecomment-1536888736
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 2bb0f80dad467d0b2460c26a5b812506034a954e `gtest: 1.12.1 -> 1.13.0` broke `protobuf` on `staging` as:

```
$ nix build --no-link -f. -L protobuf
...
protobuf> /build/source/third_party/googletest/googletest/include/gtest/internal/gtest-port.h:270:2: error: #error C++ versions less than C++14 are not supported.
protobuf>   270 | #error C++ versions less than C++14 are not supported.
protobuf>       |  ^~~~~
```

Looks like `googletest` wants at least `c++14` while `protobuf` forces `c++11` .
