From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ethminer: provide a CUDA-free version
Date: Tue, 27 Apr 2021 13:28:49 +0000
Message-ID: <120588.rc621208748@nixpkgs.nixlore.dev>
In-Reply-To: <120588.patch.a053eae5619b@nixpkgs.nixlore.dev>
References: <120588@nixpkgs.nixlore.dev> <120588.patch.a053eae5619b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120588#discussion_r621208748
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3470,7 +3470,9 @@ in
>  
>    ethash = callPackage ../development/libraries/ethash { };
>  
> -  ethminer = callPackage ../tools/misc/ethminer { };
> +  ethminer = ethminer-cuda;
> +  ethminer-cuda = callPackage ../tools/misc/ethminer { };
> +  ethminer-free = callPackage ../tools/misc/ethminer { cudatoolkit = null; withCuda = false; };

```suggestion
  ethminer-free = callPackage ../tools/misc/ethminer { withCuda = false; };
```
