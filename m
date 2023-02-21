From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] llvmPackages_latest: 14 -> 15
Date: Tue, 21 Feb 2023 19:18:09 +0000
Message-ID: <213202.c1438975968@nixpkgs.nixlore.dev>
In-Reply-To: <213202@nixpkgs.nixlore.dev>
References: <213202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213202#issuecomment-1438975968
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Current status](https://hydra.nixos.org/eval/1791006?compare=1790698): 35 new failures.

---

Pretty much all of these (excluding timeouts) look like they're coming [from `swift`](https://hydra.nixos.org/build/209420110) which looks like its failing [because of compiler lints](https://hydra.nixos.org/build/209420110/nixlog/1) (unused variables). It [doesn't look like the lint in question is new to LLVM 15](https://github.com/llvm/llvm-project/commit/cf49cae278b4e972cd2547d72f9ee7d9d69a3af4) so I'm not totally sure why we're only seeing this error now; will investigate.

EDIT: the variable in question and it's usage is [here](https://github.com/apple/swift-corelibs-libdispatch/blob/6242e802f68337760cf8655777262691af2bf898/src/shims/yield.c#L27-L37), Clang 15's `-Wunused-but-set-variable` was [updated to include pre/post increment operators](https://reviews.llvm.org/D122271) (commit [here](https://github.com/llvm/llvm-project/commit/460fc440ad8d41ca2e3882987512989b1c188fbe)). It's unfortunate that the usual [lint-suppressing `(void)var`](https://github.com/apple/swift-corelibs-libdispatch/blob/6242e802f68337760cf8655777262691af2bf898/src/shims/yield.c#L31) doesn't seem to silence the lint here. I guess we can either just disable that lint entirely (`-Wno-unused-but-set-variable` in the compile flags) or patch the source to have this variable use `__attribute__((unused))` for now.

EDIT: I misunderstood; the lint is firing on the first assignment of `spins` in the above (where `_dispatch_preemption_yield` expands to `(void)++spins`), `(void)spins` actually does fix this but was only added to upstream recently: https://github.com/apple/swift-corelibs-libdispatch/commit/915f25141a7c57b6a2a3bc8697572644af181ec5. We should just apply this patch.
