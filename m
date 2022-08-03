From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wasmedge: init at 0.10.1
Date: Wed, 03 Aug 2022 16:16:58 +0000
Message-ID: <184801.rc936874808@nixpkgs.nixlore.dev>
In-Reply-To: <184801.patch.905182010a5e@nixpkgs.nixlore.dev>
References: <184801@nixpkgs.nixlore.dev> <184801.patch.905182010a5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184801#discussion_r936874808
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11689,6 +11689,8 @@ with pkgs;
>      nodejs = nodejs_latest;
>    };
>  
> +  wasmedge = callPackage ../development/tools/wasmedge { };

Use `llvmPackages` as the argument in the package, so updates to the LLVM version suggested by upstream won't require changing all of the `12`s in the package names.

```suggestion
  wasmedge = callPackage ../development/tools/wasmedge {
    llvmPackages = llvmPackages_12;
  };
```
