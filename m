From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] llvm 15, 16: add zstd support
Date: Wed, 21 Jun 2023 14:55:24 +0000
Message-ID: <238866.c1600993392@nixpkgs.nixlore.dev>
In-Reply-To: <238866@nixpkgs.nixlore.dev>
References: <238866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238866#issuecomment-1600993392
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it necessary to mention this change in release note or something like that?

I think that's not necessary; this isn't a breaking change and `enableZstd` is enabled by default (users won't have to do anything to get the feature).

---

> Besides, I set CmakeFlags `LLVM_PREFER_STATIC_ZSTD` in llvm 15 due to [this](https://github.com/llvm/llvm-project/commit/fc1da043f4f9198303abd6f643cf23439115ce73#diff-f6c3fac0de0e2bbd79ac93b0a6aabe77d9961c5487347a2170c78ac77770d8af)

Ah, I traced `LLVM_PREFER_STATIC_ZSTD` to https://github.com/llvm/llvm-project/commit/c0b4f248df79f184adba856f13a950a53c881f3f and assumed it didn't make it into LLVM 15 (it was introduced after `15.x` branched) but it turns out that [this](https://github.com/llvm/llvm-project/commit/55d4d86e388514f8ff5872e08f0d1e5d6865acdb) and the commit changing it to [`LLVM_USE_STATIC_ZSTD`](https://github.com/llvm/llvm-project/commit/4bd3f3759259548e159aeba5c76efb9a0864e6fa) were backported to LLVM 15.

So we can just mirror the change you made to `llvmPackages_16` exactly.
