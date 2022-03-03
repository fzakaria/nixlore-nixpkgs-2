From: "waldheinz" <waldheinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_llvmPackages/libllvm:_do_not_include_static_arc?= =?utf-8?q?hives_when_shared_is_r=E2=80=A6?=
Date: Thu, 03 Mar 2022 15:04:19 +0000
Message-ID: <162607.c1058132703@nixpkgs.nixlore.dev>
In-Reply-To: <162607@nixpkgs.nixlore.dev>
References: <162607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162607#issuecomment-1058132703
X-GitHub-Login: waldheinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was a bit too optimistic when opening this PR because the stripped down version of libllvm is sufficient for mesa, but there are other derivations whicht break. E.g. `nix-build -A clang_12` bails out with

```
CMake Error at //nix/store/z3im54p2im6n9qfv93xfx06sgipyvr8f-llvm-12.0.1-dev/lib/cmake/llvm/LLVMExports.cmake:1358 (message):
  The imported target "LLVMDemangle" references the file

     "/nix/store/8m5pqkjdidzv6hhjr8gansaiq24f7rhl-llvm-12.0.1-lib/lib/libLLVMDemangle.a"
```

Would it be acceptable to move `*.a` to the `llvm-dev` package and patching the CMake file(s) accordingly? I still think that the archives do not belong to the `lib` output as they are not a runtime dependency.
