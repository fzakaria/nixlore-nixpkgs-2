From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvm_15 (and others)
Date: Thu, 12 Oct 2023 03:30:10 +0000
Message-ID: <260304.c1758856778@nixpkgs.nixlore.dev>
In-Reply-To: <260304@nixpkgs.nixlore.dev>
References: <260304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260304#issuecomment-1758856778
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for your kind response and analysis.
> 
> Considering that I do myself think it's not the most common configuration, I do actually think that overriding the packages using an overlay would be the preferred solution. And this is also the first thing I tried before bothering you. Turns out LLVM is not the most override-friendly package with its scopes and the tendency for complex packages to require multiple versions of it. This is how far I got:
> 
> ```
> final: prev:
> {
>   llvmPackages_14 = prev.llvmPackages_14.extend (final': prev': {
>     libllvm = prev'.libllvm.overrideAttrs (
>       rfinal: rprev: {
>         postPatch = (rprev.postPatch or "") + ''
>           rm test/Other/ChangePrinters/DotCfg/print-changed-dot-cfg.ll
>         '';
>       }
>     );
>   });
> }
> ```
> 
> This way, I was able to override llvm_14, but it was ineffective for llvm_15. Either it doesn't compose, or it just doesn't work for llvm_15 (will investigate this, takes time on that machine to do large compilation experiments).

Note that the `.extend` used to come from the wrong set and is now completely removed on unstable

https://github.com/NixOS/nixpkgs/pull/236203
