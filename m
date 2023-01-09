From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Mon, 09 Jan 2023 21:05:08 +0000
Message-ID: <194634.c1376312726@nixpkgs.nixlore.dev>
In-Reply-To: <194634@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#issuecomment-1376312726
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this need anything else before merge to staging?

> I think we want this PR to go into master and if we’re happy with things working (like mesa), a follow-up PR that bumps llvmPackages_latest can go into staging.

Yup, as @vcunat [suggested](https://github.com/NixOS/nixpkgs/pull/194634#issuecomment-1333385053) this PR targets `master` and doesn't bump `llvmPackages_latest`.

----

There are still changes I want to make (adding regression tests, fixing cross-compilation and use of the `llvmPackages_15`'s stdenv as a cross-compiler, running the clang/openmp/compiler-rt/libcxx/etc tests) but all of that can happen in follow up PRs; the last things blocking this PR are:
  - [x] getting the full set of cross/use-as-a-compiler configurations to at least make it through _evaluation_
    + I've been using [this script](https://gist.github.com/rrbutani/32db35ba9fe0f2183aab3d8f8410ce89)
    + as of this writing, all the configurations but use in `pkgsLLVM` on darwin evals; I think that's good enough for this PR
  - [ ] getting `llvmPackages_15.*` to build again on `aarch64-linux`, `x86_64-linux`, `aarch64-darwin`, `x86_64-darwin` (and `armv7l-linux` if someone with a machine with `armv7` support/access to the `aarch64` community build box can test)
    + [x] `.llvm` builds but dependent packages fail during configure when trying to find `libPollyISL.a` (a mixup between the `out` and `lib` outputs; just needs a patch)
      * update: done
    + [x] `lldb` on `i686-linux`
      * update: done

    + [x] `libcxxabi` build error under cross
      * postponing this; will fix in a follow-up PR
    + [x] incorrect deps on LLVM under cross; splicing issue
    + [ ] `llvm` on `x86_64-darwin`
    + [ ] waiting on `llvmPackages_15.*` to build on:
      * [x] `aarch64-darwin`
      * [x] `aarch64-linux`
      * [ ] `x86_64-darwin`: 3 failing LLVM tests
      * [x] `x86_64-linux`
      * [x] `i686-linux`
      * [x] `armv7l-linux`
        + [x] (@misuzu if you have time can you test that this still builds? I don't have access to a machine that can run 32-bit arm code at the moment)
  - [ ] adding in the remaining changes that have been made to `llvmPackages_14` in the interim
    + #186575 (and possibly #193636) are what's left on my list:
      * [x] #186575
      * [ ] #193636
    + but I'm not super confident I caught everything; I'd appreciate it if others could verify that there's nothing missing in the list in the OP
  - [ ] splitting off the monorepo source adjustments commit

I'm planning to finish the above shortly; I'll keep this post updated with the current status.

----

edit: I've switching to tracking the above in the OP.
