From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 17.40 -> 21.30
Date: Fri, 24 Dec 2021 09:19:49 +0000
Message-ID: <151019.rc774944994@nixpkgs.nixlore.dev>
In-Reply-To: <151019.rc770943255@nixpkgs.nixlore.dev>
References: <151019@nixpkgs.nixlore.dev> <151019.rc770943255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151019#discussion_r774944994
X-GitHub-Login: Atemu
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

Is it possible to patchelf it to use our libffi or are the ABIs too incompatible?
