From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pkgsStatic.llvmPackages=5F{5,6,7}.compiler-rt:_?= =?utf-8?q?fix_musl_patches_after_c=E2=80=A6?=
Date: Wed, 13 Oct 2021 23:50:04 +0000
Message-ID: <141397.c942804058@nixpkgs.nixlore.dev>
In-Reply-To: <141397@nixpkgs.nixlore.dev>
References: <141397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141397#issuecomment-942804058
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, sanitizers still fail to build if you try to turn them. And for llvm8+, we don't even try to apply this patch. There is some upstream progress for musl support as of llvm 12 (https://github.com/llvm/llvm-project/commit/7afdc89c2054d6fa3a6c2f2f24411becfc764676) but it seems other musl distros are still simply disabling the sanitizers.

So I think we should just drop this patch, and keep the sanitizers disabled on musl.
