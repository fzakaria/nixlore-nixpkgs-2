From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-x11.vulkan_beta: init at 450.56.11
Date: Sun, 13 Sep 2020 14:53:41 +0000
Message-ID: <97882.rc487539173@nixpkgs.nixlore.dev>
In-Reply-To: <97882.patch.a68646814b5e@nixpkgs.nixlore.dev>
References: <97882@nixpkgs.nixlore.dev> <97882.patch.a68646814b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97882#discussion_r487539173
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -44,7 +47,12 @@ let
> [...]
> +      if url != null then
> +        fetchurl {
> +          inherit url;
> +          sha256 = if stdenv.hostPlatform.is64bit then sha256_64bit else sha256_32bit;
> +        }
> +      else if stdenv.hostPlatform.system == "x86_64-linux" then
>          fetchurl {
>            url = "https://download.nvidia.com/XFree86/Linux-x86_64/${version}/NVIDIA-Linux-x86_64-${version}${pkgSuffix}.run";

`url or "..."` instead of another conditional?
