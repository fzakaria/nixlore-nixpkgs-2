From: "ludovicc" <ludovicc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: arrow-cpp fails to build or install on Darwin
Date: Wed, 15 Jul 2020 22:56:43 +0000
Message-ID: <93202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93202
X-GitHub-Login: ludovicc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
arrow-cpp cannot be installed on Darwin

**To Reproduce**
Steps to reproduce the behavior:
1. nix-env -i arrow-cpp

**Expected behavior**
Successful installation

**Additional context**

nix-build -A arrow-cpp from nixpkgs master fails with this error:

```
CMake Error at /nix/store/mvj3a6zmkx12kv66jx4fcxxmqsb632g9-zstd-1.4.5-dev/lib/cmake/zstd/zstdTargets.cmake:75 (message):
  The imported target "zstd::libzstd_static" references the file

     "/nix/store/35q938v1xv31c9ph8p4vqcf81rff0q89-zstd-1.4.5/lib/libzstd.a"

  but this file does not exist.  Possible reasons include:

  * The file was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and contained

     "/nix/store/mvj3a6zmkx12kv66jx4fcxxmqsb632g9-zstd-1.4.5-dev/lib/cmake/zstd/zstdTargets.cmake"

  but not all the files it references.

Call Stack (most recent call first):
  /nix/store/mvj3a6zmkx12kv66jx4fcxxmqsb632g9-zstd-1.4.5-dev/lib/cmake/zstd/ZSTDConfig.cmake:1 (include)
  cmake_modules/ThirdpartyToolchain.cmake:156 (find_package)
  cmake_modules/ThirdpartyToolchain.cmake:1857 (resolve_dependency)
  CMakeLists.txt:458 (include)
```

**Notify maintainers**
@veprbl 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.5.0, macOS 10.15.5`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(lclaude): `"nixpkgs-20.09pre233849.1d801806827"`
 - nixpkgs: `/Users/lclaude/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93202
