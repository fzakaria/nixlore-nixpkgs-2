From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `zig` cross-compilation fails: zig0: command not found
Date: Sat, 01 Apr 2023 19:22:04 +0000
Message-ID: <224266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224266
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

On an `x86_64-linux` host:

```
nix build .#pkgsCross.aarch64-multiplatform.zig
nix build .#pkgsCross.armv7l-hf-multiplatform.zig
```

### Build log

[Full build log](https://gist.githubusercontent.com/Majiir/ff79f8518b9d912f6b3181763959ee20/raw/ee5466f119bd98409eae76ff86bc2871a8da12ad/gistfile1.txt)

```
[ 95%] Building CXX object CMakeFiles/zigstage1.dir/src/stage1/tokenizer.cpp.o
[ 96%] Building CXX object CMakeFiles/zigstage1.dir/src/stage1/util.cpp.o
[ 97%] Linking CXX static library zigcpp/libzigstage1.a
[ 97%] Built target zigstage1
[ 98%] Building CXX object CMakeFiles/zig1.dir/src/stage1/zig0.cpp.o
[ 98%] Linking CXX executable zig1
[ 98%] Built target zig1
[ 99%] Building stage2 object /build/source/build/zig2.o
/nix/store/0hx32wk55ml88jrb1qxwg5c5yazfm6gf-bash-5.2-p15/bin/bash: line 1: zig1: command not found
make[2]: *** [CMakeFiles/zig2.dir/build.make:491: zig2.o] Error 127
make[1]: *** [CMakeFiles/Makefile2:233: CMakeFiles/zig2.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```

### Notify maintainers

@aiotter @andrewrk @AndersonTorres @figsoda @RossComputerGuy

### Metadata

Built from `master` @ 6b66352ef7358aea4858fc4c4178ba21d14b4396.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224266
