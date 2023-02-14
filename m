From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue for `llvmPackages_15` changes
Date: Tue, 14 Feb 2023 04:20:18 +0000
Message-ID: <213033.c1429094157@nixpkgs.nixlore.dev>
In-Reply-To: <213033@nixpkgs.nixlore.dev>
References: <213033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213033#issuecomment-1429094157
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Et7f3 Apologies for the late response.

> In the other PR this technique was used for newer requirements [#209536 (comment)](https://github.com/NixOS/nixpkgs/pull/209536#issuecomment-1402777803) it use gcc on linux and not clang which might not be the default. This patch avoid mixing compiler, What do you think ?

I believe it's okay for us to mix and match _compilers_ and that it's mixing C++ stdlib/libc impls that's cause for concern. For example, AIUI, `llvmPackages.stdenv` exists and defaults to the platform's C++ stdlib instead of always using `libc++` specifically so that some packages -- like [chromium](https://github.com/NixOS/nixpkgs/blob/587ee6ba8db49edee8a8b6c1e59e138f497548ed/pkgs/applications/networking/browsers/chromium/default.nix#L21) -- can use `clang` but can still link against other libraries compiled against `libstdc++` (default on linux targets).

In the case of `libc++`/`libc++-abi`, we aren't linking against a C++ stdlib impl anyways (and the [stdenv we use](https://github.com/NixOS/nixpkgs/pull/194634/files#diff-fb2f090fa2882cbe96de0e037fb9c1e570db8722774229ba352f095d329ba92dR261-R267) to build these packages is careful to use the platform's `libc`) so I _think_ this isn't a concern for us (those with more experience in this area should definitely feel free to weigh in or clarify).

Given that, I think using the `clang` that's built alongside `libcxx` is preferable; it mirrors how `libc++` is built in upstream LLVM and it lets us avoid having to maintain logic to select a new-enough gcc version, per-platform.

> I think I will try to enable test for libcxx on x86_64-darwin. 

That sounds great! I'll add an item for this in the OP; let me know if you open any issues or PRs and I can add them too.
