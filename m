From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] folly: 2019.11.11.00 -> 2020.09.28.00, fix build
Date: Wed, 30 Sep 2020 02:32:32 +0000
Message-ID: <99133.c701121502@nixpkgs.nixlore.dev>
In-Reply-To: <99133@nixpkgs.nixlore.dev>
References: <99133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99133#issuecomment-701121502
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fyi, this fails for me on macos:
```
builder for '/nix/store/2zd1ac73w6hyl2vqcc0fzjxwfilg6fsr-folly-2020.09.28.00.drv' failed with exit code 2; last 10 log lines:
    "_xallocx", referenced from:
        folly::threadlocal_detail::StaticMetaBase::reallocate(folly::threadlocal_detail::ThreadEntry*, unsigned int, unsigned long&) in libfolly.a(ThreadLocalDetail.cpp.o)
        folly::IOBuf::reserveSlow(unsigned long, unsigned long) in libfolly.a(IOBuf.cpp.o)
        folly::fbvector<iovec, std::__1::allocator<iovec> >::reserve(unsigned long) in libfolly.a(IOBuf.cpp.o)
        void folly::fbvector<iovec, std::__1::allocator<iovec> >::emplace_back_aux<iovec>(iovec&&) in libfolly.a(IOBuf.cpp.o)
  ld: symbol(s) not found for architecture x86_64
  clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
```
~~Looks like it requires the 10.13 SDK now.~~ Never mind, looks like marsam has the correct solution
