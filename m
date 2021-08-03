From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dmd D compiler update
Date: Tue, 03 Aug 2021 20:57:04 +0000
Message-ID: <127932.rc682096887@nixpkgs.nixlore.dev>
In-Reply-To: <127932.patch.07bd04971df2@nixpkgs.nixlore.dev>
References: <127932@nixpkgs.nixlore.dev> <127932.patch.07bd04971df2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127932#discussion_r682096887
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4066,7 +4066,19 @@ in
>  
>    dleyna-server = callPackage ../development/libraries/dleyna-server { };
>  
> -  dmd = callPackage ../development/compilers/dmd { };
> +  dmd_2_95 = callPackage ../development/compilers/dmd
> +  { version = "2.095.1";
> +    inherit (darwin.apple_sdk.frameworks) Foundation;
> +  };

```suggestion
  dmd_2_95 = callPackage ../development/compilers/dmd {
    version = "2.095.1";
    inherit (darwin.apple_sdk.frameworks) Foundation;
  };
```
