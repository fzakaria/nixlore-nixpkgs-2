From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cudaPackages: bump default cudaPackages_11_7 -> cudaPackages_11_8
Date: Mon, 19 Jun 2023 03:22:41 +0000
Message-ID: <224927.rc1233482490@nixpkgs.nixlore.dev>
In-Reply-To: <224927@nixpkgs.nixlore.dev>
References: <224927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224927#discussion_r1233482490
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4991,12 +4991,18 @@ self: super: with self; {
> [...]
>  
>    jaxlib-build = callPackage ../development/python-modules/jaxlib rec {
>      inherit (pkgs.darwin) cctools;
>      # Some platforms don't have `cudaSupport` defined, hence the need for 'or false'.
>      cudaSupport = pkgs.config.cudaSupport or false;
> +    # 2023-05-11: fails on the error below with cudaPackages_11_8, drop asap
> +    # cp: cannot stat '/nix/store/...-cudatoolkit-11.8.0-merged/include/./include': No such file or directory
> +    cudaPackages = pkgs.cudaPackages_11_7;

```suggestion
```

Should have been fixed in https://github.com/NixOS/nixpkgs/pull/234053; 11.8 should work.
