From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Tue, 31 Oct 2023 21:15:41 +0000
Message-ID: <258614.c1788045935@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1788045935
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps a better way to have the commits would be to have a commit which lands the fixed llvmPackages_git, and then a commit which copies that to llvmPackages_17.

> The reason for my above suggestion is that the diff between the git directory and the 17 directory at the end of this PR is minimal as expected.

:+1: As long as the copy from `llvmPackages_16` (whether to `_git` or to `_17`) is separated from the subsequent changes, I'm happy; updating `_git` first and then copying it to `_17` seems just as reasonable as going the other way.

For `_16` -> `_git`, not separating the copy is definitely not as painful but there's enough of a delta that I think it'd be helpful:
```console
❯ git diff --stat ../nixpkgs-master/pkgs/development/compilers/llvm/16 ../nixpkgs-master/pkgs/development/compilers/llvm/git/
 ../nixpkgs-master/pkgs/development/compilers/llvm/{16 => git}/clang/default.nix                                        | 18 ++++++++++++------
 ../nixpkgs-master/pkgs/development/compilers/llvm/{16 => git}/clang/gnu-install-dirs.patch                             | 82 +++++++++++++++++++++++++++++++++++++++-------------------------------------------
 /dev/null => ../nixpkgs-master/pkgs/development/compilers/llvm/git/compiler-rt/codesign.patch                          | 33 +++++++++++++++++++++++++++++++++
 ../nixpkgs-master/pkgs/development/compilers/llvm/{16 => git}/compiler-rt/default.nix                                  | 41 +++++++++++++----------------------------
 ../nixpkgs-master/pkgs/development/compilers/llvm/{16 => git}/compiler-rt/normalize-var.patch                          | 24 ++++++++++++------------
 ../nixpkgs-master/pkgs/development/compilers/llvm/{16 => git}/default.nix                                              | 44 +++++++++++++++-----------------------------
 ../nixpkgs-master/pkgs/development/compilers/llvm/{16 => git}/libcxx/default.nix                                       |  8 +++++++-
 ../nixpkgs-master/pkgs/development/compilers/llvm/{16 => git}/libcxxabi/default.nix                                    | 14 +++++++++++++-
 ../nixpkgs-master/pkgs/development/compilers/llvm/{16 => git}/lld/gnu-install-dirs.patch                               | 46 +++++++++++++++++++++++-----------------------
 ../nixpkgs-master/pkgs/development/compilers/llvm/16/lldb/cpu_subtype_arm64e_replacement.patch => /dev/null            | 12 ------------
 ../nixpkgs-master/pkgs/development/compilers/llvm/{16 => git}/lldb/procfs.patch                                        | 10 ++--------
 ../nixpkgs-master/pkgs/development/compilers/llvm/{16 => git}/lldb/resource-dir.patch                                  | 15 +++++++--------
 ../nixpkgs-master/pkgs/development/compilers/llvm/{16 => git}/llvm/default.nix                                         | 45 ++++++++++++++++++++-------------------------
 ../nixpkgs-master/pkgs/development/compilers/llvm/{16 => git}/llvm/gnu-install-dirs.patch                              | 47 ++++++++++++-----------------------------------
 ../nixpkgs-master/pkgs/development/compilers/llvm/{16 => git}/llvm/lit-shell-script-runner-set-dyld-library-path.patch |  9 +++++++++
 ../nixpkgs-master/pkgs/development/compilers/llvm/{16 => git}/openmp/default.nix                                       |  3 ---
 ../nixpkgs-master/pkgs/development/compilers/llvm/{16 => git}/openmp/fix-find-tool.patch                               | 19 ++++++++-----------
 ../nixpkgs-master/pkgs/development/compilers/llvm/{16 => git}/openmp/run-lit-directly.patch                            | 12 ++++++++++++
 18 files changed, 237 insertions(+), 245 deletions(-)
```
