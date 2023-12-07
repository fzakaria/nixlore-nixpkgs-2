From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Thu, 07 Dec 2023 00:44:57 +0000
Message-ID: <258614.rc1418165349@nixpkgs.nixlore.dev>
In-Reply-To: <258614.patch.d6d5c8a14e32@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev> <258614.patch.d6d5c8a14e32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#discussion_r1418165349
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/default.nix b/pkgs/development/compilers/llvm/17/default.nix
> @@ -0,0 +1,361 @@
> [...]
> +      src = callPackage ({ runCommand }: runCommand "lldb-src-${version}" {} ''
> +        mkdir -p "$out"
> +        cp -r ${monorepoSrc}/cmake "$out"
> +        cp -r ${monorepoSrc}/lldb "$out"
> +      '') { };
> +      cmakeFlags = [
> +        "-DCLANG_RESOURCE_DIR=../../../../${libclang.lib}"
> +      ];

Would you mind putting this in `pkgs/development/compilers/llvm/common/lldb.nix`, with `lib.optionals (lib.versionAtLeast release_version "17")`?
