From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.6.8 -> 0.7.1
Date: Sat, 12 Sep 2020 15:45:13 +0000
Message-ID: <97730.c691508093@nixpkgs.nixlore.dev>
In-Reply-To: <97730@nixpkgs.nixlore.dev>
References: <97730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97730#issuecomment-691508093
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build for me on macos 10.14:

```
/tmp/nix-build-solc-0.7.1.drv-0/source/libsmtutil/CVC4Interface.cpp:231:24: error: call to constructor of 'CVC4::BitVector' is ambiguous
                                        m_context.mkConst(CVC4::BitVector(1, size_t(0)))
                                                          ^               ~~~~~~~~~~~~
/nix/store/4j8gspc6s2vlrdghbw8mn36aan8r6z3l-cvc4-1.8/include/cvc4/util/bitvector.h:47:3: note: candidate constructor
  BitVector(unsigned size, uint32_t z) : d_size(size), d_value(z)
  ^
/nix/store/4j8gspc6s2vlrdghbw8mn36aan8r6z3l-cvc4-1.8/include/cvc4/util/bitvector.h:59:3: note: candidate constructor
  BitVector(unsigned size, uint64_t z) : d_size(size), d_value(z)
  ^
/nix/store/4j8gspc6s2vlrdghbw8mn36aan8r6z3l-cvc4-1.8/include/cvc4/util/bitvector.h:33:3: note: candidate constructor
  BitVector(unsigned size, const Integer& val)
  ^
/nix/store/4j8gspc6s2vlrdghbw8mn36aan8r6z3l-cvc4-1.8/include/cvc4/util/bitvector.h:64:3: note: candidate constructor
  BitVector(unsigned size, const BitVector& q)
  ^
1 error generated.
make[2]: *** [libsmtutil/CMakeFiles/smtutil.dir/build.make:160: libsmtutil/CMakeFiles/smtutil.dir/CVC4Interface.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:518: libsmtutil/CMakeFiles/smtutil.dir/all] Error 2
make: *** [Makefile:149: all] Error 2
```
