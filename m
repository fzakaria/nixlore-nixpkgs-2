From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_14.{mlir,flang}: init
Date: Sat, 11 Feb 2023 04:56:30 +0000
Message-ID: <163878.c1426616284@nixpkgs.nixlore.dev>
In-Reply-To: <163878@nixpkgs.nixlore.dev>
References: <163878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163878#issuecomment-1426616284
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ConnorBaker Thanks for the heads-up about `rocm`; I missed that they're [building `mlir` now](https://github.com/NixOS/nixpkgs/blob/724bfc0892363087709bd3a5a1666296759154b1/pkgs/development/compilers/llvm/rocm/default.nix#L468-L521).

---

I've got an `mlir` package (that builds on @dtzWill's work here) for LLVM 15 [here](https://github.com/rrbutani/iree-nixpkgs/blob/7dada343ad295a11c81519b21b3f5947c5325864/pkgs/llvm/15/mlir/default.nix) that I've been meaning to clean up and contribute to `nixpkgs`. I think I got it to the point where the libraries and the MLIR python bindings work and the docs build (and IIRC I ended up finding [workarounds](https://github.com/rrbutani/iree-nixpkgs/blob/7dada343ad295a11c81519b21b3f5947c5325864/pkgs/llvm/15/mlir/default.nix#L102-L103) for some of the [pain points](https://github.com/NixOS/nixpkgs/pull/163878/files#diff-43f1b2abb1f207ccab92f2e3e1bbab685880f035e5ab0872ff92a95c69727704R21-R27) this PR ran into) but it still needs work for CUDA support and I don't think I got all the tests to pass.

---

re: Triton: do you happen to know what their plan is for the version of LLVM/MLIR they will require? I'm not familiar with Triton (and I couldn't find an answer after quickly glancing at their repo; they make reference to LLVM 11 and their CMake scripts seem to accept any LLVM version 6.0+) but other projects I've worked with that use MLIR tend to track upstream very closely and generally don't seem to line up their releases with LLVM/MLIR releases.

EDIT: I think we're fine; they seem to use LLVM/MLIR releases ([currently 14.0.6](https://github.com/openai/triton/issues/1154#issuecomment-1419455783)) instead of HEAD, albeit [their own distributions](https://github.com/ptillet/triton-llvm-releases).
