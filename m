From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cudaPackages: bump default cudaPackages_11_7 -> cudaPackages_11_8
Date: Wed, 10 May 2023 07:44:22 +0000
Message-ID: <224927.rc1189487036@nixpkgs.nixlore.dev>
In-Reply-To: <224927@nixpkgs.nixlore.dev>
References: <224927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224927#discussion_r1189487036
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4991,12 +4991,14 @@ self: super: with self; {
> [...]
> +    cudaPackages = pkgs.cudaPackages_11_7;
>    };
>  
>    jaxlib-build = callPackage ../development/python-modules/jaxlib rec {
>      inherit (pkgs.darwin) cctools;
>      # Some platforms don't have `cudaSupport` defined, hence the need for 'or false'.
>      cudaSupport = pkgs.config.cudaSupport or false;
> +    cudaPackages = pkgs.cudaPackages_11_7;

Meaning here^^^
"# $(date -I): xxxx fails (how?) with cudaPackages_11_8, drop asap"

Or anything to your taste
