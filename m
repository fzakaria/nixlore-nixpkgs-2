From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] llvm 15, 16: add zstd support
Date: Wed, 21 Jun 2023 08:36:08 +0000
Message-ID: <238866.c1600425355@nixpkgs.nixlore.dev>
In-Reply-To: <238866@nixpkgs.nixlore.dev>
References: <238866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238866#issuecomment-1600425355
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for continuing to work on this; a few more things:
> 
> * [x]  can you change your commit to start with `llvm_16` instead of `llvm 16`? ofborg picks up the former and it's convention
> 
> * [x]  as [mentioned in #238266 LLVM 16+](https://github.com/NixOS/nixpkgs/pull/238266#pullrequestreview-1484846591) has a [`LLVM_USE_STATIC_ZSTD` option](https://github.com/llvm/llvm-project/commit/fc1da043f4f9198303abd6f643cf23439115ce73); given the direction [bzip2, zstd: Add `enableStatic` option #237563](https://github.com/NixOS/nixpkgs/pull/237563) is headed (i.e. potentially having static/dynamic library outputs present with `isStatic = false`/`isStatic = true` respectively IIUC) I think it'd be good to add something like this to `cmakeFlags`:
>       ```nix
>       ++ lib.optional enableZstd "-DLLVM_USE_STATIC_ZSTD=${toString stdenv.hostPlatform.isStatic}"
>       ```
> 
> * [x]  as mentioned, now that we're targeting `staging` anyways we can apply these changes (minus the `LLVM_USE_STATIC_ZSTD` bit) to `llvmPackages_15` in this PR

Besides, I set CmakeFlags `LLVM_PREFER_STATIC_ZSTD` in llvm 15 due to [this](https://github.com/llvm/llvm-project/commit/fc1da043f4f9198303abd6f643cf23439115ce73#diff-f6c3fac0de0e2bbd79ac93b0a6aabe77d9961c5487347a2170c78ac77770d8af)
