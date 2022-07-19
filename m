From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.24.06 -> 6.26.04
Date: Tue, 19 Jul 2022 16:25:58 +0000
Message-ID: <182037.c1189302723@nixpkgs.nixlore.dev>
In-Reply-To: <182037@nixpkgs.nixlore.dev>
References: <182037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182037#issuecomment-1189302723
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So we need to patch `llvm9` (which means re-compile it I guess) because this `PIE` flag is backported by ROOT developer?
> 
> Is this flag information only (mostly)? I'm just wondering if we want to jump to ROOT 6.26 (in the research group I belong to) in the future, we can just use the official `llvm9` w/o this patch to speed up compilation :-)

I'm not sure. It was originally suggested in #169579 and it does fix the compilation. You should be able to get the overridden version of `llvm_9` from cache.nixos.org same way as before once this is merged.

> I'm looking at the original pull request for `llvm`: https://reviews.llvm.org/D80871
> 
> Not sure if the `llvm/tools/llvm-readobj/ELFDumper.cpp` should also be patched? Maybe `root` itself never uses this tool so the change is not carried over?

Seems to be not needed. I assume that llvm-tools are not used by ROOT.
