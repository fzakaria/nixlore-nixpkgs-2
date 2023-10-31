From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Tue, 31 Oct 2023 20:29:07 +0000
Message-ID: <258614.c1787984728@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1787984728
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can use `git diff-tree` to see that the contents of the git directory and the llvm directory are almost identical on the `llvmPackages_17: init` commit as it stands curently.
> 
> (Note: this command is written to continue to work even in the face of rebases but it requires you have the branch for this pull request checked out)
> 
> ```
> $ git diff-tree -r $(git rev-parse $(git rev-parse ':/llvmPackages_17: init'):pkgs/development/compilers/llvm/{git,17})
> :000000 100644 0000000000000000000000000000000000000000 20d35c9f3ea913631e5a5bdeefc1a7244350aead A	lldb/cpu_subtype_arm64e_replacement.patch
> ```
> 
> So that commit adds only the `cpu_subtype_arm64e_replacement.patch` patch, apparently. You can also verify this with `git diff --no-index 17 git` if you have the init commit checked out.

@pwaller Thanks for the commands.

While `lldb/cpu_subtype_arm64e_replacement.patch` is the only file _added_ (when compared against `_git`), this PR makes many modifications to existing files:

(As an aside: my understanding is that this PR bases `llvmPackages_17` on `_16` and then replaces `_git` with a copy of `_17`; @RossComputerGuy please chime in if this is incorrect.)

```console
❯ git diff --stat ../nixpkgs-master/pkgs/development/compilers/llvm/16 pkgs/development/compilers/llvm/17/
 {../nixpkgs-master/pkgs/development/compilers/llvm/16 => pkgs/development/compilers/llvm/17}/clang/default.nix                |  4 ++++
 {../nixpkgs-master/pkgs/development/compilers/llvm/16 => pkgs/development/compilers/llvm/17}/clang/gnu-install-dirs.patch     | 29 +++++++++--------------------
 {../nixpkgs-master/pkgs/development/compilers/llvm/16 => pkgs/development/compilers/llvm/17}/default.nix                      | 20 +++++++++-----------
 {../nixpkgs-master/pkgs/development/compilers/llvm/16 => pkgs/development/compilers/llvm/17}/libcxx/default.nix               |  4 ----
 ../nixpkgs-master/pkgs/development/compilers/llvm/16/libcxx/gnu-install-dirs.patch => /dev/null                               | 22 ----------------------
 {../nixpkgs-master/pkgs/development/compilers/llvm/16 => pkgs/development/compilers/llvm/17}/libcxxabi/gnu-install-dirs.patch | 12 ++++++------
 {../nixpkgs-master/pkgs/development/compilers/llvm/16 => pkgs/development/compilers/llvm/17}/libunwind/default.nix            |  4 ----
 ../nixpkgs-master/pkgs/development/compilers/llvm/16/libunwind/gnu-install-dirs.patch => /dev/null                            | 22 ----------------------
 ../nixpkgs-master/pkgs/development/compilers/llvm/16/lldb/resource-dir.patch => /dev/null                                     | 14 --------------
 {../nixpkgs-master/pkgs/development/compilers/llvm/16 => pkgs/development/compilers/llvm/17}/llvm/default.nix                 | 32 ++------------------------------
 {../nixpkgs-master/pkgs/development/compilers/llvm/16 => pkgs/development/compilers/llvm/17}/llvm/gnu-install-dirs.patch      | 42 +++++++++---------------------------------
 ../nixpkgs-master/pkgs/development/compilers/llvm/16/llvm/llvm-lit-cfg-add-libs-to-dylib-path.patch => /dev/null              | 79 -------------------------------------------------------------------------------
 {../nixpkgs-master/pkgs/development/compilers/llvm/16 => pkgs/development/compilers/llvm/17}/openmp/default.nix               |  1 -
 ../nixpkgs-master/pkgs/development/compilers/llvm/16/openmp/fix-find-tool.patch => /dev/null                                  | 21 ---------------------
 14 files changed, 39 insertions(+), 267 deletions(-)
```

Using `openmp/fix-find-tool.patch` as an example: it would helpful to know why this patch was dropped for LLVM17+ (a quick [peek at upstream](https://github.com/llvm/llvm-project/blob/309d55140c46384b6de7a7573206cbeba3f7077f/openmp/libomptarget/DeviceRTL/CMakeLists.txt#L28-L33) doesn't reveal anything that obviously obviates it).

Isolating these changes from the initial copy makes this PR easier to review and (more importantly) having this context recorded in the commit history is (in my opinion) valuable. I won't speak for the other maintainers but: while it's definitely possible to trace changes back via blame -> init commit -> PR -> comment on the PR with details, not having to do this makes my life easier.

> So I'm unclear if there is a change that @RossComputerGuy needs to fulfil here.

Apologies, I did not mean to imply this is a blocker for merging this PR. While I'd appreciate such a change it's not a requirement.

I can't speak for the other LLVM package maintainers but I think it's safe to say that this is unrelated to the lack of feedback on this PR.

> I'm worried that this PR is currently stalled, possibly without reason (or unclear reasons), anda s time goes on this becomes harder to merge since divergances will creep in with llvmPackages git and elsewhere. In the meantime, if it were merged, others could be testing and improving it as well, so there is an opportunity cost to not merging.

I sympathize. However, I share Ryan's concerns; ideally we'd have at least some of the LLVM package maintainers have a good understanding of what changes were made and why.

Unfortunately I still don't have much free time to devote to contributing to nixpkgs. I will try my best to leave a review ~~by the end of tomorrow~~ this week.
