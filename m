From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 17.40 -> 21.30
Date: Thu, 16 Dec 2021 21:48:42 +0000
Message-ID: <151019.rc770943255@nixpkgs.nixlore.dev>
In-Reply-To: <151019.patch.9e47e6097156@nixpkgs.nixlore.dev>
References: <151019@nixpkgs.nixlore.dev> <151019.patch.9e47e6097156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151019#discussion_r770943255
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -250,7 +250,15 @@ in {
>  
>      akvcam = callPackage ../os-specific/linux/akvcam { };
>  
> -    amdgpu-pro = callPackage ../os-specific/linux/amdgpu-pro { };
> +    amdgpu-pro = callPackage ../os-specific/linux/amdgpu-pro {
> +      libffi = pkgs.libffi.overrideAttrs (orig: rec {

This is gross, but it depends on libffi.so.7, and we don't seem to have that anywhere else.  Maybe there's a better place for it.
