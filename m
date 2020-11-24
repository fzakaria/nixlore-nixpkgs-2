From: "locallycompact" <locallycompact@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error building tensorflow-gpu
Date: Tue, 24 Nov 2020 20:23:12 +0000
Message-ID: <104801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104801
X-GitHub-Login: locallycompact
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I get this error when building tensorflowWithCuda.
```
ERROR: /build/output/external/hwloc/BUILD.bazel:229:1: C++ compilation of rule '@hwloc//:hwloc' failed (Exit 1)
[7,212 / 12,420] 31 actions running
    Compiling external/mkl_dnn/src/cpu/cpu_engine.cpp; 42s local
    @mkl_dnn//:mkldnn_single_threaded; 42s local
    @mkl_dnn//:mkldnn_single_threaded; 28s local
    @mkl_dnn//:mkldnn_single_threaded; 25s local
    Compiling external/mkl_dnn/src/cpu/cpu_reorder.cpp; 23s local
    Compiling external/mkl_dnn/src/cpu/rnn/ref_rnn.cpp; 14s local
    Compiling .../xla/service/cpu/runtime_single_threaded_conv2d.cc; 9s local
    Compiling .../service/cpu/runtime_single_threaded_matmul.cc; 9s local ...
external/hwloc/hwloc/topology.c:45:10: fatal error: sys/sysctl.h: No such file or directory
 #include <sys/sysctl.h>
```
Steps to reproduce:
```
nix-shell -p python37Packages.tensorflowWithCuda
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104801
