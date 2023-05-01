From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clazy: init at 1.11
Date: Mon, 01 May 2023 20:19:06 +0000
Message-ID: <223254.rc1181860742@nixpkgs.nixlore.dev>
In-Reply-To: <223254.patch.40cf55bfff73@nixpkgs.nixlore.dev>
References: <223254@nixpkgs.nixlore.dev> <223254.patch.40cf55bfff73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223254#discussion_r1181860742
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14419,6 +14419,10 @@ with pkgs;
>      inherit (llvmPackages_latest) clang;
>    };
>  
> +  clazy = callPackage ../development/tools/analysis/clazy {
> +    llvmPackages = llvmPackages_latest;


```suggestion
    llvmPackages = llvmPackages_latest;
    stdenv = llvmPackages_latest.stdenv;
```
Let's use the same version of clang


```
nix-repl> clangStdenv.cc.version
"11.1.0"
nix-repl> llvmPackages_latest.clang.version
"14.0.6"
nix-repl> llvmPackages_latest.stdenv.cc.version
"14.0.6"
```
