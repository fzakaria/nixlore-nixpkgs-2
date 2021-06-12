From: "Ashe" <Ashe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amdvlk-2021.q2.4 - chrono:995:42: internal compiler error: Segmentation fault
Date: Sat, 12 Jun 2021 11:37:39 +0000
Message-ID: <126663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126663
X-GitHub-Login: Ashe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Cannot seem to do my routine `rebuild switch` today - I believe that the PR #126078 has something to do with it that's where compilation fails:
```
[858/2360] Building CXX object compiler/llpc/llvm/lib/Transforms/IPO/CMakeFiles/LLVMipo.dir/CalledValuePropagation.cpp.oKpp.o
FAILED: compiler/llpc/llvm/lib/Transforms/IPO/CMakeFiles/LLVMipo.dir/CalledValuePropagation.cpp.o
/nix/store/35pnk5kwi26m3ph2bc7dxwjnavpzl8cn-gcc-wrapper-10.3.0/bin/g++ -DGTEST_HAS_RTTI=0 -D_GNU_SOURCE -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS -Icompiler/llpc/llvm/lib/Transforms/IPO -I/build/amdvlk-src/drivers/llvm-project/llvm/lib/Transforms/IPO -Icompiler/llpc/llvm/include -I/build/amdvlk-src/drivers/llvm-project/llvm/include -fPIC -fno-semantic-interposition -fvisibility-inlines-hidden -Werror=date-time -Wall -Wextra -Wno-unused-parameter -Wwrite-strings -Wcast-qual -Wno-missing-field-initializers -pedantic -Wno-long-long -Wimplicit-fallthrough -Wno-maybe-uninitialized -Wno-class-memaccess -Wno-redundant-move -Wno-pessimizing-move -Wno-noexcept-type -Wdelete-non-virtual-dtor -Wsuggest-override -Wno-comment -Wmisleading-indentation -fdiagnostics-color -ffunction-sections -fdata-sections -O3 -DNDEBUG  -fno-exceptions -fno-rtti -std=c++14 -MD -MT compiler/llpc/llvm/lib/Transforms/IPO/CMakeFiles/LLVMipo.dir/CalledValuePropagation.cpp.o -MF compiler/llpc/llvm/lib/Transforms/IPO/CMakeFiles/LLVMipo.dir/CalledValuePropagation.cpp.o.d -o compiler/llpc/llvm/lib/Transforms/IPO/CMakeFiles/LLVMipo.dir/CalledValuePropagation.cpp.o -c /build/amdvlk-src/drivers/llvm-project/llvm/lib/Transforms/IPO/CalledValuePropagation.cpp
In file included from /build/amdvlk-src/drivers/llvm-project/llvm/include/llvm/Support/raw_ostream.h:20,
                 from /build/amdvlk-src/drivers/llvm-project/llvm/include/llvm/ADT/FloatingPointMode.h:17,
                 from /build/amdvlk-src/drivers/llvm-project/llvm/include/llvm/ADT/APFloat.h:21,
                 from /build/amdvlk-src/drivers/llvm-project/llvm/include/llvm/IR/Type.h:17,
                 from /build/amdvlk-src/drivers/llvm-project/llvm/include/llvm/IR/DerivedTypes.h:23,
                 from /build/amdvlk-src/drivers/llvm-project/llvm/include/llvm/IR/Function.h:29,
                 from /build/amdvlk-src/drivers/llvm-project/llvm/include/llvm/IR/PassManager.h:45,
                 from /build/amdvlk-src/drivers/llvm-project/llvm/include/llvm/Transforms/IPO/CalledValuePropagation.h:22,
                 from /build/amdvlk-src/drivers/llvm-project/llvm/lib/Transforms/IPO/CalledValuePropagation.cpp:19:
/nix/store/h3f8rn6wwanph9m3rc1gl0lldbr57w3l-gcc-10.3.0/include/c++/10.3.0/chrono:995:42: internal compiler error: Segmentation fault
  995 |    const time_point<_Clock, _Dur2>& __rhs)
      |                                          ^
Please submit a full bug report,
with preprocessed source if appropriate.
See <https://gcc.gnu.org/bugs/> for instructions.
[873/2360] Building CXX object compiler/llpc/llvm/lib/Transforms/IPO/CMakeFiles/LLVMipo.dir/AttributorAttributes.cpp.o
ninja: build stopped: subcommand failed.
builder for '/nix/store/akaqjfs6hvgrbzzinhx5n0m27c787mzf-amdvlk-2021.Q2.4.drv' failed with exit code 1
cannot build derivation '/nix/store/03dbda4yqylll20xg0hh05rwmc212jrb-opengl-drivers.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mwxy69mbvx77qa02bpdcp4kfwjwyfwl6-steam-run-usr-target.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yvv1ichdp43b8hf9xsb4h5rriv0czfg2-steam-usr-target.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k7xscybgnnnlj8d7qrq70xnyf9shcrv5-nixos-tmpfiles.d.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qn1khlr6p29yiv3yq44lzl70wwfi9z5f-steam-fhs.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ardj09rsn7v3jb0fpg8nd3qjxnq9yc2g-steam-run-fhs.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dpkxnss6lx7idhhb098z0r6jpqfpmb2v-steam-run.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jgylh3ilh9wdjrf2h7vbscfif7gsc4xp-steam.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1my272ldypi7g13apd1r4vxa9b27x23l-tmpfiles.d.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cka8svl7wamsj9rbx8drm9mm46z5ydi4-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sbvmv6fx77h10z5pd3z55x3y6zz9lqxq-steam-run.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mhy1is9y6jpadzzz7xpymxpvg003spnk-steam.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ab4rai0gf33v9333v6ksg3mi9qnw4chz-nixos-system-nixos-21.11pre294801.432fc2d9a67.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ab4rai0gf33v9333v6ksg3mi9qnw4chz-nixos-system-nixos-21.11pre294801.432fc2d9a67.drv' failed
```
Let me know if there's anything else you need to provide.

**To Reproduce**
It seems to be `steam` trying to be built, where amdvlk is a `dependency`. A link to my `configuration.nix` file can be found [here](https://github.com/Ashe/dotfiles/blob/e3c83fa118933798f1948299a378f29aa391a6a2/system/configuration.nix), and has worked just fine up until now.

**Expected behavior**
Everything compiles without issue.

**Notify maintainers**
@Flakebi

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.40, NixOS, 21.11pre294109.fbfb79400a0 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"home-manager, nixos-21.11pre294801.432fc2d9a67"`
 - channels(ashe): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126663
