From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should ghcWithPackages withLLVM default to true on platforms where ghc requires llvm?
Date: Mon, 15 Mar 2021 01:42:21 +0000
Message-ID: <116235.c799034030@nixpkgs.nixlore.dev>
In-Reply-To: <116235@nixpkgs.nixlore.dev>
References: <116235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116235#issuecomment-799034030
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I must admit I haven't touched or used the stock ghc in nixpkgs for a long time, since we ship our own ones in haskell.nix to be independent of what ever nixpkgs does. For anything that's not x86, or explicitly set to not use LLVM we do enable `useLLVM`.  (https://github.com/input-output-hk/haskell.nix/blob/bab2eaea62be97649e0d38ef9e3bd313b92cf21d/compiler/ghc/default.nix#L22-L52)

In general GHC up to 9.2 has Native Code Gens for: PowerPC, SPARC, X86 only. From 9.2 this will also include AArch64, but no AArch32.
