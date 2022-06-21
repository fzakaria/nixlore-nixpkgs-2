From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poac: init at 0.4.1
Date: Tue, 21 Jun 2022 00:21:43 +0000
Message-ID: <178258.rc902063222@nixpkgs.nixlore.dev>
In-Reply-To: <178258.patch.8e89f701d36f@nixpkgs.nixlore.dev>
References: <178258@nixpkgs.nixlore.dev> <178258.patch.8e89f701d36f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178258#discussion_r902063222
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9524,6 +9524,8 @@ with pkgs;
>  
>    pngquant = callPackage ../tools/graphics/pngquant { };
>  
> +  poac = callPackage ../development/tools/poac { };

If by any reason Clang is mandatory instead of the default GCC, use this:
```
  poac = callPackage ../development/tools/poac {
     stdenv = llvmPackages.stdenv;
  };
```

or, more elegantly,

```suggestion
  poac = callPackage ../development/tools/poac {
    inherit (llvmPackages) stdenv;
  };
```
