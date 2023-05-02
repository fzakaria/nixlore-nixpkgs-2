From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clazy: init at 1.11
Date: Tue, 02 May 2023 10:24:39 +0000
Message-ID: <223254.rc1182367441@nixpkgs.nixlore.dev>
In-Reply-To: <223254.rc1181645876@nixpkgs.nixlore.dev>
References: <223254@nixpkgs.nixlore.dev> <223254.rc1181645876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223254#discussion_r1182367441
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/clazy/default.nix b/pkgs/development/tools/analysis/clazy/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    makeWrapper
> +    llvmPackages.clang
> +    llvmPackages.llvm
> +    llvmPackages.libclang

[Nix automatically computes all the runtime dependencies of a derivation](https://nixos.org/guides/nix-pills/automatic-runtime-dependencies.html), although I'm not aware of the implementation details, I believe this is the correct way

```
nix-store -q --references /nix/store/p4gwp54jjrbzi24ddgm1qz7g354kj7w2-clazy-1.11                                                                                                            main
...
/nix/store/w2nhdkmich4l416ip426qmcw9jja5f8z-clang-wrapper-14.0.6
/nix/store/p4gwp54jjrbzi24ddgm1qz7g354kj7w2-clazy-1.11
```
