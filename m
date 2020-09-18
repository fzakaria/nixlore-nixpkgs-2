From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/darwin: assemble full clang toolchain
Date: Fri, 18 Sep 2020 06:16:32 +0000
Message-ID: <94427.r491172461@nixpkgs.nixlore.dev>
In-Reply-To: <94427@nixpkgs.nixlore.dev>
References: <94427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94427#pullrequestreview-491172461
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two commits here:
- the first is the minimal set of changes to produce a functional stdenv after updating the bootstrap tools
- the second is to try to improve the correctness of the bootstrapping change, and is not complete (looking for feedback)

The main change in the second commit is to match the [toolchain wrapper in `llvm/7/default.nix`](https://github.com/nixos/nixpkgs/blob/72b9660dc18ba347f7cd41a9504fc181a6d87dc3/pkgs/development/compilers/llvm/7/default.nix#L70-L78) and include `libcxxabi` in `extraPackages`. Testing with only the first commit shows that it works without this, so maybe it's not important. In order to include `libcxxabi`, I had to be careful when building it to avoid a reference to the bootstrap version. For this I took the bootstrapping logic from `llvm/7/default.nix` [[1]](https://github.com/NixOS/nixpkgs/blob/72b9660dc18ba347f7cd41a9504fc181a6d87dc3/pkgs/development/compilers/llvm/7/default.nix#L113-L127), [[2]](https://github.com/NixOS/nixpkgs/blob/72b9660dc18ba347f7cd41a9504fc181a6d87dc3/pkgs/development/compilers/llvm/7/default.nix#L174-L183). This existing bootstrapping logic is driven by `stdenv.hostPlatform.useLLVM`, which I initially expected to be true for Darwin as it is an llvm/clang based stdenv, but it appears to be unrelated (used for wasi cross compilation).

I've spent a bit of time inspecting the darwin stdenv. I noticed that the bootstrap tools don't appear to be swapped out incrementally through the stages as they are in linux. The second commit also includes an attempt to make this more well behaved.
