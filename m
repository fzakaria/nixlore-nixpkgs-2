From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Thu, 07 Dec 2023 00:47:09 +0000
Message-ID: <258614.rc1418166527@nixpkgs.nixlore.dev>
In-Reply-To: <258614.patch.d6d5c8a14e32@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev> <258614.patch.d6d5c8a14e32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#discussion_r1418166527
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/git/llvm/default.nix b/pkgs/development/compilers/llvm/git/llvm/default.nix
> @@ -94,34 +105,6 @@ in stdenv.mkDerivation (rec {
> [...]
> -    #     https://stackoverflow.com/a/35570229
> -    #   - other LLVM subprojects deal with this issue by having their `lit`
> -    #     configuration set these env vars for us; it makes sense to do the same
> -    #     for LLVM:
> -    #     + https://github.com/llvm/llvm-project/blob/4c106cfdf7cf7eec861ad3983a3dd9a9e8f3a8ae/clang-tools-extra/test/Unit/lit.cfg.py#L22-L31
> -    #
> -    # !!! TODO: look into upstreaming this patch
> -    ./llvm-lit-cfg-add-libs-to-dylib-path.patch

Please also (rebase and) restore this patch, as it is mandatory for tests to work on darwin.
