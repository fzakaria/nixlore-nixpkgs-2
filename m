From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mbedtls_3: init at 3.2.1
Date: Tue, 06 Dec 2022 10:21:43 +0000
Message-ID: <204658.rc1040772051@nixpkgs.nixlore.dev>
In-Reply-To: <204658.patch.985c8dbe14eb@nixpkgs.nixlore.dev>
References: <204658@nixpkgs.nixlore.dev> <204658.patch.985c8dbe14eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204658#discussion_r1040772051
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21476,7 +21476,9 @@ with pkgs;
>  
>    maxflow = callPackage ../development/libraries/maxflow { };
>  
> -  mbedtls = callPackage ../development/libraries/mbedtls { };
> +  mbedtls_2 = callPackage ../development/libraries/mbedtls/2.nix { };
> +  mbedtls_3 = callPackage ../development/libraries/mbedtls/3.nix { };
> +  mbedtls = mbedtls_3;

```suggestion
  mbedtls = callPackage ../development/libraries/mbedtls/3.nix { };
```
so people don't opt into version 3 explicitly
