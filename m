From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Sun, 08 Oct 2023 10:29:56 +0000
Message-ID: <258614.c1751990019@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1751990019
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so the above (hidden comments) don't work because it's not an exposed cmake variable. And unfortunately this isn't very amenable to being overridden. However, there is a (Slightly) hacky way to do it without a patch. Any opinions?

Method:
https://github.com/llvm/llvm-project/blob/32f719776552542691f14e786400fc222b7416f1/cmake/Modules/GetClangResourceDir.cmake#L12-L13

CLANG_RESOURCE_PREFIX is tacked on to the `ARG_PREFIX` here:
https://github.com/llvm/llvm-project/blob/32f719776552542691f14e786400fc222b7416f1/cmake/Modules/GetClangResourceDir.cmake#L22

The `ARG_PREFIX` is fed in via `PREFIX` here:
https://github.com/llvm/llvm-project/blob/32f719776552542691f14e786400fc222b7416f1/lldb/cmake/modules/LLDBStandalone.cmake#L138

The unfortunate part is that it starts with `Clang_DIR=${clang.dev}/../../..` which becomes, e.g. `/nix/store/[hash]-clang-17.0.2-dev/lib/cmake/clang` and then renders it as `${Clang_DIR}/../../../${CLANG_RESOURCE_PREFIX}`. But since we know `${Clang_DIR}/../../../` resolves to a directory with three components in it, and one additional component is inserted in GetClangResourceDir (`/bin`) we can strip those three components by having `CLANG_RESOURCE_PREFIX` begin with `../../../../` followed by what we want to set it to.

Therefore, I think instead of a resource-dirs patch lldb should have a cmake arg: `-DCLANG_RESOURCE_DIR=../../../../${libclang.lib}`. I don't know if this could work for older LLVMs or not, so there is a little bit more work for someone to do to figure out how this should be wired given all the cmakeFlags logic lives in `common/lldb.nix`.
