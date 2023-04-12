From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aarch64-support for NVIDIA closed and open source drivers
Date: Wed, 12 Apr 2023 09:14:29 +0000
Message-ID: <225741.rc1163853196@nixpkgs.nixlore.dev>
In-Reply-To: <225741.rc1162869315@nixpkgs.nixlore.dev>
References: <225741@nixpkgs.nixlore.dev> <225741.rc1162869315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225741#discussion_r1163853196
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -67,6 +68,11 @@ let
>            url = args.url or "https://download.nvidia.com/XFree86/Linux-x86/${version}/NVIDIA-Linux-x86-${version}${pkgSuffix}.run";
>            sha256 = sha256_32bit;
>          }
> +      else if stdenv.hostPlatform.system == "aarch64-linux" && sha256_aarch64 != null then
> +        fetchurl {
> +          url = args.url or "https://us.download.nvidia.com/XFree86/aarch64/${version}/NVIDIA-Linux-aarch64-${version}${pkgSuffix}.run";

I did the double check and only package I found difference in URLs was the aarch64-package, the path has only aarch64 in US mirror where there is Linux-aarch64 in the path of the international mirror
