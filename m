From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib: fix darwin build
Date: Sat, 13 Aug 2022 06:43:42 +0000
Message-ID: <184395.c1213845129@nixpkgs.nixlore.dev>
In-Reply-To: <184395@nixpkgs.nixlore.dev>
References: <184395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184395#issuecomment-1213845129
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure on ofborg is:
```
ERROR: /private/tmp/nix-build-bazel-build-jaxlib-0.3.0.drv-0/output/external/org_tensorflow/tensorflow/compiler/mlir/hlo/BUILD:400:18: TdGenerate external/org_tensorflow/tensorflow/compiler/mlir/hlo/lib/Dialect/mhlo/IR/mhlo_canonicalize.inc failed: (Illegal instruction): mlir-tblgen failed: error executing command bazel-out/darwin-opt-exec-50AE0418/bin/external/llvm-project/mlir/mlir-tblgen -gen-rewriters external/org_tensorflow/tensorflow/compiler/mlir/hlo/lib/Dialect/mhlo/IR/mhlo_canonicalize.td -I ... (remaining 17 arguments skipped)
```

I've had that locally when nix was confused on what the current system architecture was, because it was running on an M1 with rosetta, but I'm not sure why that would happen on an x86_64 mac. I've seen in it some of the past builds too, but not all, so it seems to only affect specific machines.
