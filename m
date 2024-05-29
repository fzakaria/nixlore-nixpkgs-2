From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] clang-tools: move into llvmPackages
Date: Wed, 29 May 2024 14:28:43 +0000
Message-ID: <191698.rc1618996147@nixpkgs.nixlore.dev>
In-Reply-To: <191698.rc1616710354@nixpkgs.nixlore.dev>
References: <191698@nixpkgs.nixlore.dev> <191698.rc1616710354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191698#discussion_r1618996147
X-GitHub-Login: ShamrockLee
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

Since `clang-tools` is a wrapper of (a part of) `clang-unwrapped`, the build process would be more straightforward to pass `clang-unwrapped` as a shell variable. It's also okay to string-interpolate it directly.

As for the version, it makes sense to pass it from the llvmPackage an `<pkg>.override` argument.

> You should be able to drop clang-unwrapped from this package's attrs

Are we removing the attribute to prevent people from accessing the `clang-unwrapped` package used via the attribute (or even try to override it via `<pkg>.overrideAttrs`) but encourage accessing/overriding via `llvmPackages` instead?
