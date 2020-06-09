From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Silent runtime error due to not finding LLVMPolly.so
Date: Tue, 09 Jun 2020 17:45:01 +0000
Message-ID: <89954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89954
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Applications using https://github.com/pocl/pocl silently die at runtime when built with SLEEF and llvm 10. LD_DEBUG=libs reveals this to be due to a missing symbol "getPollyPluginInfov" which seems like it's part of llvm-polly. The llvm path in the nix store does contain a library called LLVMPolly.so, but llvm-lib (which llvm-config sets as the library path) does not.

**To Reproduce**
Steps to reproduce the behavior:
1. Build pocl with host CPU devices, SLEEF and ICD enabled.
2. Use said ICD to run any OpenCL application (clinfo will probably do)
3. application exits silently, setting LD_DEBUG=libs shows fatal error message about getPollyPluginInfov

**Expected behavior**
Applications making use of polly Just Work with no tweaks now that it is included in the default llvm package.

**Notify maintainers**

@ggreif @DieGoldeneEnte were active in the PR that enabled polly by default so I guess you might know something useful.

**Metadata**
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: llvmPackages_10
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89954
