From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcWithPackages: set withLLVM if hostPlatform is not x86_64
Date: Mon, 03 May 2021 08:41:48 +0000
Message-ID: <121494.c831115812@nixpkgs.nixlore.dev>
In-Reply-To: <121494@nixpkgs.nixlore.dev>
References: <121494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121494#issuecomment-831115812
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there anything that could break from this?

I don't think so, this only puts LLVM programs in `PATH`.

> What about darwin do we need LLVM there?

<https://github.com/NixOS/nixpkgs/issues/116235#issuecomment-799034030>

> I must admit I haven't touched or used the stock ghc in nixpkgs for a long time, since we ship our own ones in haskell.nix to be independent of what ever nixpkgs does. For anything that's not x86, or explicitly set to not use LLVM we do enable useLLVM. (https://github.com/input-output-hk/haskell.nix/blob/bab2eaea62be97649e0d38ef9e3bd313b92cf21d/compiler/ghc/default.nix#L22-L52)
>
> In general GHC up to 9.2 has Native Code Gens for: PowerPC, SPARC, X86 only. From 9.2 this will also include AArch64, but no AArch32.
