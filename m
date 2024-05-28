From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] clang-tools: move into llvmPackages
Date: Tue, 28 May 2024 07:11:06 +0000
Message-ID: <191698.rc1616710354@nixpkgs.nixlore.dev>
In-Reply-To: <191698.patch.eb572c420d34@nixpkgs.nixlore.dev>
References: <191698@nixpkgs.nixlore.dev> <191698.patch.eb572c420d34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191698#discussion_r1616710354
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang-tools/default.nix b/pkgs/development/compilers/llvm/common/clang-tools/default.nix
> @@ -1,17 +1,22 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation {
> +  unwrapped = clang-unwrapped;
>  
>    pname = "clang-tools";
> -  version = lib.getVersion unwrapped;
> +  version = lib.getVersion clang-unwrapped;

nit: the scope that's used in `llvmPackages` already has `version`:

https://github.com/NixOS/nixpkgs/blob/0179f8c547879eb26016fb1dcda2904001487a3d/pkgs/development/compilers/llvm/18/default.nix#L61

You should be able to drop `clang-unwrapped` from this package's attrs (and all of the `llvmPackages_*` set's `callPackage`s for `clang-tools`) and just ask for `version` in this package's attrs.
