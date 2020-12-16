From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amdvlk-2020.Q4.6: Internal compiler error
Date: Wed, 16 Dec 2020 10:11:56 +0000
Message-ID: <107017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107017
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

After updating my system flake to nixpkgs 77b7d8b4d681343e62c4f1b678c9d312fd49ca80 and triggering a rebuild, the new amdvlk-2020.Q4.6 fails to build
```
[...]
amdvlk> [472/2299] Building CXX object compiler/llpc/llvm/lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/MachinePostDominators.cpp.oer.cpp.o
amdvlk> FAILED: compiler/llpc/llvm/lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/MachinePostDominators.cpp.o
amdvlk> /nix/store/b96dqbx6pri2xp2xxlq6i269virrdaw6-gcc-wrapper-9.3.0/bin/g++ -DGTEST_HAS_RTTI=0 -D_GNU_SOURCE -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS -Icompiler/llpc/llvm/lib/CodeGen -I/build/amdvlk-src/drivers/llvm-project/llvm/lib/CodeGen -Icompiler/llpc/llvm/include -I/build/amdvlk-src/drivers/llvm-project/llvm/include -fPIC -fvisibility-inlines-hidden -Werror=date-time -Wall -Wextra -Wno-unused-parameter -Wwrite-strings -Wcast-qual -Wno-missing-field-initializers -pedantic -Wno-long-long -Wimplicit-fallthrough -Wno-maybe-uninitialized -Wno-class-memaccess -Wno-redundant-move -Wno-noexcept-type -Wdelete-non-virtual-dtor -Wsuggest-override -Wno-comment -fdiagnostics-color -ffunction-sections -fdata-sections -O3 -DNDEBUG  -fno-exceptions -fno-rtti -std=c++14 -MD -MT compiler/llpc/llvm/lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/MachinePostDominators.cpp.o -MF compiler/llpc/llvm/lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/MachinePostDominators.cpp.o.d -o compiler/llpc/llvm/lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/MachinePostDominators.cpp.o -c /build/amdvlk-src/drivers/llvm-project/llvm/lib/CodeGen/MachinePostDominators.cpp
amdvlk> during RTL pass: jump
amdvlk> In file included from /build/amdvlk-src/drivers/llvm-project/llvm/include/llvm/CodeGen/MachineDominators.h:22,
amdvlk>                  from /build/amdvlk-src/drivers/llvm-project/llvm/include/llvm/CodeGen/MachinePostDominators.h:17,
amdvlk>                  from /build/amdvlk-src/drivers/llvm-project/llvm/lib/CodeGen/MachinePostDominators.cpp:14:
amdvlk> /build/amdvlk-src/drivers/llvm-project/llvm/include/llvm/Support/GenericDomTree.h: In member function 'llvm::DominatorTreeBase<NodeT, IsPostDom>& llvm::DominatorTreeBase<NodeT, IsPostDom>::operator=(llvm::DominatorTreeBase<NodeT, IsPostDom>&&) [with NodeT = llvm::MachineBasicBlock; bool IsPostDom = true]':
amdvlk> /build/amdvlk-src/drivers/llvm-project/llvm/include/llvm/Support/GenericDomTree.h:284:3: internal compiler error: Segmentation fault
amdvlk>   284 |   }
amdvlk>       |   ^
amdvlk> Please submit a full bug report,
amdvlk> with preprocessed source if appropriate.
amdvlk> See <https://gcc.gnu.org/bugs/> for instructions.
amdvlk> [483/2299] Building CXX object compiler/llpc/llvm/lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/MachinePipeliner.cpp.oKKK
amdvlk> ninja: build stopped: subcommand failed.
error: --- Error -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
builder for '/nix/store/wzh1zdzv3lwrj1j6hscjr5j89xl58if9-amdvlk-2020.Q4.6.drv' failed with exit code 1
[...]
```
**To Reproduce**

Steps to reproduce the behavior:
1. Build amdvtk package at nixpkgs revision 77b7d8b4d681343e62c4f1b678c9d312fd49ca80

**Expected behavior**

Package should build and not crash the compiler.

**Notify maintainers**

@daniekdk @Flakebi

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.12, NixOS, 21.03.20201211.73237f9 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201201_5a6ddb3`
 - channels(frijters): `""`
 - channels(root): `"nixos, nixos-unstable-20.09pre225264.683c68232e9"`
 - nixpkgs: `/etc/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
    - amdvlk
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107017
