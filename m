From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_14: Fix build on aarch64-linux
Date: Sun, 27 Nov 2022 13:10:18 +0000
Message-ID: <201485.rc1032929257@nixpkgs.nixlore.dev>
In-Reply-To: <201485.patch.176a7a316077@nixpkgs.nixlore.dev>
References: <201485@nixpkgs.nixlore.dev> <201485.patch.176a7a316077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201485#discussion_r1032929257
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/14/clang/default.nix b/pkgs/development/compilers/llvm/14/clang/default.nix
> @@ -1,6 +1,14 @@
> [...]
> +, monorepoSrc
> +, runCommand
> +, substituteAll
> +, cmake
> +, libxml2
> +, libllvm
> +, version
> +, python3

I'm not a fan of reformatting code in commits like `llvmPackages_14: Add -lgcc to NIX_LDFLAGS for lldb`. IMO that belongs in a separate commit (especially since https://github.com/NixOS/nixpkgs/pull/201485/commits/b93b4f60855d15fc7784b5fc5c57cb0c3cd899b2 doesn't seem to make any functional changes in this file at all so maybe this change was added by accident?).
