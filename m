From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel-watcher: 0.14.0 -> 0.17.0 & fix on Darwin
Date: Sat, 30 Jul 2022 05:42:44 +0000
Message-ID: <180251.c1200096413@nixpkgs.nixlore.dev>
In-Reply-To: <180251@nixpkgs.nixlore.dev>
References: <180251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180251#issuecomment-1200096413
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's failing to build on ofborg:
```
ERROR: /private/tmp/nix-build-bazel-watcher-0.17.0.drv-0/source/ibazel/BUILD:17:10: GoLink ibazel/ibazel_/ibazel failed: (Exit 1): builder failed: error executing command bazel-out/darwin_arm64-opt-exec-2B5CBBC6/bin/external/go_sdk/builder link -sdk external/go_sdk -installsuffix darwin_arm64 -arc ... (remaining 141 arguments skipped)
external/go_sdk/pkg/tool/darwin_arm64/link: external/go_sdk/pkg/tool/darwin_arm64/link: running dsymutil failed: exit status 1
xcode-select: error: no developer tools were found at '/Applications/Xcode.app', and no install could be requested (perhaps no UI is present), please install manually from 'developer.apple.com'.
```
from: https://sourcegraph.com/github.com/golang/go@9a2001a8cc75b1ceda17da828edcee93c9d9f42c/-/blob/src/cmd/link/internal/ld/lib.go?L1802

It looks like it should work:

```
> nix-shell --pure -A bazel-watcher

[nix-shell:/Users/uri/github/NixOS/nixpkgs]$ clang --print-prog-name dsymutil
/nix/store/higg4by7swjh04xwhg3yps8r0kq55a29-Toolchains/XcodeDefault.xctoolchain/bin/dsymutil

[nix-shell:/Users/uri/github/NixOS/nixpkgs]$ dsymutil --version
LLVM (http://llvm.org/):
  LLVM version 11.1.0
  Optimized build.
  Default target: x86_64-apple-darwin21.6.0
  Host CPU: skylake
```

but `rules_go` does its own path setup: https://sourcegraph.com/github.com/bazelbuild/rules_go@v0.34.0/-/blob/go/private/context.bzl?L445-469

```python
path_set = {}
if "PATH" in env:
    for p in env["PATH"].split(ctx.configuration.host_path_separator):
        path_set[p] = None
cgo_tools = cgo_context_info.cgo_tools
tool_paths = [
    cgo_tools.c_compiler_path,
    cgo_tools.ld_executable_path,
    cgo_tools.ld_static_lib_path,
    cgo_tools.ld_dynamic_lib_path,
]
for tool_path in tool_paths:
    tool_dir, _, _ = tool_path.rpartition("/")
    path_set[tool_dir] = None
paths = sorted(path_set.keys())
if ctx.configuration.host_path_separator == ":":
    # HACK: ":" is a proxy for a UNIX-like host.
    # The tools returned above may be bash scripts that reference commands
    # in directories we might not otherwise include. For example,
    # on macOS, wrapped_ar calls dirname.
    if "/bin" not in path_set:
        paths.append("/bin")
    if "/usr/bin" not in path_set:
        paths.append("/usr/bin")
env["PATH"] = ctx.configuration.host_path_separator.join(paths)
```

which results in a path like `/nix/store/crr10ycqxwms8m2clc1b1bc26w6z6p8z-cctools-port-949.0.1/bin:external/local_config_cc:/bin:/usr/bin`, which results in:
```
$ cc_wrapper.sh --print-prog-name dsymutil
/usr/bin/dsymutil
```

the cgo tools are configured in:

https://sourcegraph.com/github.com/bazelbuild/rules_go@v0.34.0/-/blob/go/private/context.bzl?L585

the tools paths of the toolchain being used for CGO is:
```
    tool_paths = {"ar": "/nix/store/crr10ycqxwms8m2clc1b1bc26w6z6p8z-cctools-port-949.0.1/bin/libtool",
        "ld": "/nix/store/higg4by7swjh04xwhg3yps8r0kq55a29-Toolchains/XcodeDefault.xctoolchain/bin/ld",
        "llvm-cov": "None",
        "cpp": "/nix/store/higg4by7swjh04xwhg3yps8r0kq55a29-Toolchains/XcodeDefault.xctoolchain/bin/cpp",
        "gcc": "cc_wrapper.sh",
        "dwp": "/usr/bin/dwp",
        "gcov": "None",
        "nm": "/nix/store/higg4by7swjh04xwhg3yps8r0kq55a29-Toolchains/XcodeDefault.xctoolchain/bin/nm",
        "objcopy": "/usr/bin/objcopy",
        "objdump": "/usr/bin/objdump",
        "strip": "/nix/store/higg4by7swjh04xwhg3yps8r0kq55a29-Toolchains/XcodeDefault.xctoolchain/bin/strip"},
```
you'd think that `/nix/store/higg4by7swjh04xwhg3yps8r0kq55a29-Toolchains/XcodeDefault.xctoolchain/bin` would appear in the `PATH` since it's the directory where `ld` is, but if you look at how the tools paths are converted into actions configs you can see most of them are ignored:

https://sourcegraph.com/github.com/bazelbuild/bazel@5.2.0/-/blob/src/main/java/com/google/devtools/build/lib/rules/cpp/CppActionConfigs.java?L1015

| cgo_tools           | action                   | tool                                                                         |
| ------------------- | ------------------------ | ---------------------------------------------------------------------------- |
| c_compiler_path     | c++-compile              | cc_wrapper.sh                                                                |
| ld_executable_path  | c++-link-executable      | cc_wrapper.sh                                                                |
| ld_static_lib_path  | c++-link-static-library  | /nix/store/crr10ycqxwms8m2clc1b1bc26w6z6p8z-cctools-port-949.0.1/bin/libtool |
| ld_dynamic_lib_path | c++-link-dynamic-library | cc_wrapper.sh                                                                |
