From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smlnj: fix x86_64-darwin build
Date: Sun, 27 Jun 2021 16:22:27 +0000
Message-ID: <128204.rc659344996@nixpkgs.nixlore.dev>
In-Reply-To: <128204.patch.4a4fc6c9c91b@nixpkgs.nixlore.dev>
References: <128204@nixpkgs.nixlore.dev> <128204.patch.4a4fc6c9c91b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128204#discussion_r659344996
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12055,8 +12055,9 @@ in
>  
>    shmig = callPackage ../development/tools/database/shmig { };
>  
> +  # smlnjBootstrap should be redundant, now that smlnj works on Darwin natively
>    smlnjBootstrap = callPackage ../development/compilers/smlnj/bootstrap.nix { };
> -  smlnj = callPackage ../development/compilers/smlnj { };
> +  smlnj = callPackage ../development/compilers/smlnj { inherit (darwin) Libsystem; };

```suggestion
  smlnj = callPackage ../development/compilers/smlnj {
    inherit (darwin) Libsystem;
  };
```
