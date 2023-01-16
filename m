From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_[staging]_stdenv:_gcc=5F11_=E2=86=92_gcc=5F12?=
Date: Mon, 16 Jan 2023 02:51:50 +0000
Message-ID: <206907.rc1070777809@nixpkgs.nixlore.dev>
In-Reply-To: <206907.patch.5fddee717e35@nixpkgs.nixlore.dev>
References: <206907@nixpkgs.nixlore.dev> <206907.patch.5fddee717e35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206907#discussion_r1070777809
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23357,10 +23357,7 @@ with pkgs;
>  
>    vsqlite = callPackage ../development/libraries/vsqlite { };
>  
> -  vte = callPackage ../development/libraries/vte {
> -    # Needs GCC ≥10 but aarch64 defaults to GCC 9.
> -    stdenv = clangStdenv;
> -  };
> +  vte = callPackage ../development/libraries/vte { };

Last resort:

```suggestion
  vte = callPackage ../development/libraries/vte {
    # Needs GCC ≥10 but aarch64 defaults to GCC 9.
    stdenv = if stdenv.isLinux && stdenv.isAarch64 && stdenv.cc.isGNU then clangStdenv else stdenv;
  };
```
