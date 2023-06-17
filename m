From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add zstd support for llvm 16
Date: Sat, 17 Jun 2023 16:00:26 +0000
Message-ID: <238266.r1484846591@nixpkgs.nixlore.dev>
In-Reply-To: <238266@nixpkgs.nixlore.dev>
References: <238266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238266#pullrequestreview-1484846591
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for opening this PR! `zstd` support in LLVM is definitely something we overlooked.

---

A few comments:
  - `zstd` support in `clang` and `lld` did land in LLVM 16 but `zstd` was added to the LLVM support library in LLVM 15: https://github.com/llvm/llvm-project/commit/e939bf67e34037970192fa90ad22ab7628f5de33; can you amend this PR to backport this change to `llvmPackages_15` as well?
    + edit: will do in a follow up PR
  - [ ] it'd be nice to have some tests for this (i.e. a passthru test on `clang` that attempts to pass `-gz=zstd` if `enableZstd` is `true` on the underlying `llvm`) but I don't think it's a blocker for this PR
  - [ ] LLVM also has a [`LLVM_USE_STATIC_ZSTD` option](https://github.com/llvm/llvm-project/commit/fc1da043f4f9198303abd6f643cf23439115ce73) (added LLVM 16) that does not appear to be autodetected; we may want to pass this explicitly as part of the cmake flags when `stdenv.hostPlatform.isStatic` is `true` (though I am not sure if this is actually required...)
