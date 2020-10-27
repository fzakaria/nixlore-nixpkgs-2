From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.6.8 -> 0.7.4
Date: Tue, 27 Oct 2020 20:24:53 +0000
Message-ID: <101873.c717517468@nixpkgs.nixlore.dev>
In-Reply-To: <101873@nixpkgs.nixlore.dev>
References: <101873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101873#issuecomment-717517468
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run on darwin:

Result of `nixpkgs-review pr 101873` [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python37Packages.slither-analyzer
- slither-analyzer (python38Packages.slither-analyzer)
- solc
```
[ 10%] Building CXX object liblangutil/CMakeFiles/langutil.dir/SourceReferenceFormatter.cpp.o                                                                                               /private/var/folders/r4/k85s52jx3555ckj0wty615s00000gp/T/nix-build-solc-0.7.4.drv-0/source/libsmtutil/CVC4Interface.cpp:237:24: error: call to constructor of 'CVC4::BitVector' is ambiguous                                        m_context.mkConst(CVC4::BitVector(1, size_t(0)))
                                                          ^               ~~~~~~~~~~~~
/nix/store/gkv6xs7vnw0jq46wips9jh6lk3jjib7r-cvc4-1.8/include/cvc4/util/bitvector.h:47:3: note: candidate constructor
  BitVector(unsigned size, uint32_t z) : d_size(size), d_value(z)
  ^
/nix/store/gkv6xs7vnw0jq46wips9jh6lk3jjib7r-cvc4-1.8/include/cvc4/util/bitvector.h:59:3: note: candidate constructor
  BitVector(unsigned size, uint64_t z) : d_size(size), d_value(z)
  ^
/nix/store/gkv6xs7vnw0jq46wips9jh6lk3jjib7r-cvc4-1.8/include/cvc4/util/bitvector.h:33:3: note: candidate constructor
  BitVector(unsigned size, const Integer& val)
  ^
/nix/store/gkv6xs7vnw0jq46wips9jh6lk3jjib7r-cvc4-1.8/include/cvc4/util/bitvector.h:64:3: note: candidate constructor
  BitVector(unsigned size, const BitVector& q)
  ^
1 error generated.
make[2]: *** [libsmtutil/CMakeFiles/smtutil.dir/build.make:160: libsmtutil/CMakeFiles/smtutil.dir/CVC4Interface.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:518: libsmtutil/CMakeFiles/smtutil.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 11%] Building CXX object liblangutil/CMakeFiles/langutil.dir/SourceReferenceFormatterHuman.cpp.o
[ 11%] Building CXX object liblangutil/CMakeFiles/langutil.dir/Token.cpp.o
[ 12%] Building CXX object libevmasm/CMakeFiles/evmasm.dir/ControlFlowGraph.cpp.o
[ 12%] Building CXX object libevmasm/CMakeFiles/evmasm.dir/ExpressionClasses.cpp.o
[ 12%] Building CXX object libevmasm/CMakeFiles/evmasm.dir/GasMeter.cpp.o
[ 12%] Linking CXX static library liblangutil.a
[ 12%] Built target langutil
[ 12%] Building CXX object libevmasm/CMakeFiles/evmasm.dir/Instruction.cpp.o
[ 13%] Building CXX object libevmasm/CMakeFiles/evmasm.dir/JumpdestRemover.cpp.o
[ 13%] Building CXX object libevmasm/CMakeFiles/evmasm.dir/KnownState.cpp.o
[ 13%] Building CXX object libevmasm/CMakeFiles/evmasm.dir/LinkerObject.cpp.o
[ 13%] Building CXX object libevmasm/CMakeFiles/evmasm.dir/PathGasMeter.cpp.o
[ 14%] Building CXX object libevmasm/CMakeFiles/evmasm.dir/PeepholeOptimiser.cpp.o
[ 14%] Building CXX object libevmasm/CMakeFiles/evmasm.dir/SemanticInformation.cpp.o
[ 14%] Building CXX object libevmasm/CMakeFiles/evmasm.dir/SimplificationRules.cpp.o
[ 14%] Linking CXX static library libevmasm.a
[ 14%] Built target evmasm
make: *** [Makefile:149: all] Error 2
```
