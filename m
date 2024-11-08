From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.clang: bind linker on compiling clang
Date: Fri, 08 Nov 2024 11:02:29 +0000
Message-ID: <220595.c2464416649@nixpkgs.nixlore.dev>
In-Reply-To: <220595@nixpkgs.nixlore.dev>
References: <220595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220595#issuecomment-2464416649
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I'm late for the party, but I want to advocate for rejecting this PR.

Rationale:
* Clang is a cross compiler by default. 
* Clang is expensive to rebuild (in compute and storage).
* Compiler wrappers are exceedingly cheap (instant to rebuild and negligible in storage).

Therefore, it's so much better to handle this in a wrapper, we should do so even if it means a little bit of pain for some use cases. Note that I'm not saying other use cases should be harder: it's just that they probably need to be enabled in a different way.

One observation is that developing the alternative way should be much easier, since it will only involve a rebuild of the compiler wrapper, and not the compiler.

Another observation is that if you do this right, you never have to rebuild clang, because you can simply use one which is already a cache hit. The effect is that you can get to cross compiling your desired workload much faster.

See for example a case where I eliminated a rebuild of clang, enabling reuse of the one in cache.nixos.org: https://github.com/NixOS/nixpkgs/pull/351685

There has also been some discussion about tweaking `LLVM_TARGETS_TO_BUILD` so that we only build the target platform in. This would lead to smaller clang builds, which is great. If we do this, I hope we could also find a way to have an `llvmPackagesWithAllTargets`, and use this one for cross compilation, so that only a single extra thing needs to be built/cached to enable all cross compilation for a given `buildPlatform`.
