From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Fri, 20 Oct 2023 18:51:42 +0000
Message-ID: <258614.c1773235978@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1773235978
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on riscv64-linux ([full log](https://github.com/NixOS/nixpkgs/files/13057630/log.txt))

```
[3508/4265] Linking CXX executable bin/dsymutil
FAILED: bin/dsymutil 
: && /nix/store/ssd0wgr6ghara4b4bcgpn347p8sjrwg9-gcc-wrapper-12.3.0/bin/g++ -fPIC -fno-semantic-interposition -fvisibility-inlines-hidden -Werror=date-time -fno-lifetime-dse -Wall -Wextra -Wno-unused-parameter -Wwrite-strings -Wcast-qual -Wno-missing-field-initializers -pedantic -Wno-long-long -Wimplicit-fallthrough -Wno-maybe-uninitialized -Wno-nonnull -Wno-class-memaccess -Wno-redundant-move -Wno-pessimizing-move -Wno-noexcept-type -Wdelete-non-virtual-dtor -Wsuggest-override -Wno-comment -Wno-misleading-indentation -Wctad-maybe-unsupported -fdiagnostics-color -ffunction-sections -fdata-sections -O3 -DNDEBUG -Wl,--build-id=sha1    -Wl,-rpath-link,/build/llvm-src-17.0.2/llvm/build/./lib  -Wl,--gc-sections tools/dsymutil/CMakeFiles/dsymutil.dir/dsymutil.cpp.o tools/dsymutil/CMakeFiles/dsymutil.dir/BinaryHolder.cpp.o tools/dsymutil/CMakeFiles/dsymutil.dir/CFBundle.cpp.o tools/dsymutil/CMakeFiles/dsymutil.dir/DebugMap.cpp.o tools/dsymutil/CMakeFiles/dsymutil.dir/DwarfLinkerForBinary.cpp.o tools/dsymutil/CMakeFiles/dsymutil.dir/MachODebugMapParser.cpp.o tools/dsymutil/CMakeFiles/dsymutil.dir/MachOUtils.cpp.o tools/dsymutil/CMakeFiles/dsymutil.dir/Reproducer.cpp.o tools/dsymutil/CMakeFiles/dsymutil.dir/SymbolMap.cpp.o -o bin/dsymutil  -Wl,-rpath,"\$ORIGIN/..//nix/store/gscd58vx2can6lv9yx54vn3y27gb8rl1-llvm-17.0.2-lib/lib:/build/llvm-src-17.0.2/llvm/build/lib:"  lib/libLLVM-17.so && :
/nix/store/lka9n2qv3sdpp84zxr9gw1azda5pyjzw-binutils-2.40/bin/ld: tools/dsymutil/CMakeFiles/dsymutil.dir/dsymutil.cpp.o: undefined reference to symbol '__atomic_fetch_and_1@@LIBATOMIC_1.0'
/nix/store/lka9n2qv3sdpp84zxr9gw1azda5pyjzw-binutils-2.40/bin/ld: /nix/store/4a1h5nw6wvhk39wsm34yh3ij5n5rdsp2-gcc-12.3.0-lib/lib/libatomic.so.1: error adding symbols: DSO missing from command line
collect2: error: ld returned 1 exit status
```

Of course since riscv64-linux is >tier2 this is not blocking.

(I tested it by cherry-picking on e35dcc04a3853da485a396bdd332217d0ac9054f to avoid bootstrapping, it might have affected the result)

---

edit: will be fixed by #268097 (see #268067 for details)
