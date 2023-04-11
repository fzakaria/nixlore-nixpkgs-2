From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aarch64-support for NVIDIA closed and open source drivers
Date: Tue, 11 Apr 2023 19:55:15 +0000
Message-ID: <225741.rc1163261303@nixpkgs.nixlore.dev>
In-Reply-To: <225741.rc1162869315@nixpkgs.nixlore.dev>
References: <225741@nixpkgs.nixlore.dev> <225741.rc1162869315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225741#discussion_r1163261303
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

Actually it should be possible to do both:
```nix
{
  urls = if args ? url then [ args.url ] else [
    "https://us.download.nvidia.com/XFree86/aarch64/${version}/NVIDIA-Linux-aarch64-${version}${pkgSuffix}.run"
    "https://download.nvidia.com/XFree86/Linux-aarch64/${version}/NVIDIA-Linux-aarch64-${version}${pkgSuffix}.run"
  ];
}
```

repeat for each of the sources, that should make it download from the US cdn if available, otherwise fall back to the international one.

I do seem to remember that the urls appear to vary by architecture, so you'd need to double-check what the right directory structure is.
