From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: 5.1.1 -> 5.4.2
Date: Thu, 05 Aug 2021 14:20:57 +0000
Message-ID: <132325.rc683499785@nixpkgs.nixlore.dev>
In-Reply-To: <132325.patch.b2d4ec432315@nixpkgs.nixlore.dev>
References: <132325@nixpkgs.nixlore.dev> <132325.patch.b2d4ec432315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132325#discussion_r683499785
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
> @@ -164,91 +197,89 @@ stdenv.mkDerivation {
> [...]
> +     substituteInPlace llvm-project/clang/lib/Driver/ToolChains/Linux.cpp \
> +       --replace 'SysRoot + "/usr/lib' '"${glibc}/lib" "'
> +     substituteInPlace llvm-project/clang/lib/Driver/ToolChains/Linux.cpp \
> +       --replace 'LibDir = "lib";' 'LibDir = "${glibc}/lib";'
> +     substituteInPlace llvm-project/clang/lib/Driver/ToolChains/Linux.cpp \
> +       --replace 'LibDir = "lib64";' 'LibDir = "${glibc}/lib";'
> +     substituteInPlace llvm-project/clang/lib/Driver/ToolChains/Linux.cpp \
> +       --replace 'LibDir = X32 ? "libx32" : "lib64";' 'LibDir = "${glibc}/lib";'

```suggestion
     substituteInPlace llvm-project/clang/lib/Driver/ToolChains/Linux.cpp \
       --replace 'SysRoot + "/lib' '"${glibc}/lib" "' \
       --replace 'SysRoot + "/usr/lib' '"${glibc}/lib" "' \
       --replace 'LibDir = "lib";' 'LibDir = "${glibc}/lib";' \
       --replace 'LibDir = "lib64";' 'LibDir = "${glibc}/lib";' \
       --replace 'LibDir = X32 ? "libx32" : "lib64";' 'LibDir = "${glibc}/lib";'
```
