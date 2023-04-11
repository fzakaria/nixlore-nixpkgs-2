From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aarch64-support for NVIDIA closed and open source drivers
Date: Tue, 11 Apr 2023 14:02:16 +0000
Message-ID: <225741.rc1162869315@nixpkgs.nixlore.dev>
In-Reply-To: <225741.patch.2a6b15d371f3@nixpkgs.nixlore.dev>
References: <225741@nixpkgs.nixlore.dev> <225741.patch.2a6b15d371f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225741#discussion_r1162869315
X-GitHub-Login: Kiskae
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

There have been problems previously with the US cdn getting blocked, should probably use `https://download.nvidia.com/XFree86/Linux-aarch64/`
