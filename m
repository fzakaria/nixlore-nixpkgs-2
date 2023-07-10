From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages: add jetson support
Date: Mon, 10 Jul 2023 16:53:22 +0000
Message-ID: <242050.rc1258595186@nixpkgs.nixlore.dev>
In-Reply-To: <242050.patch.679ad3d3eb20@nixpkgs.nixlore.dev>
References: <242050@nixpkgs.nixlore.dev> <242050.patch.679ad3d3eb20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242050#discussion_r1258595186
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6870,6 +6870,17 @@ with pkgs;
> [...]
> +    cudaFlags = prev.cudaFlags.override {
> +      cudaCapabilities = [
> +        "6.2"
> +        "7.2"
> +        "8.7"
> +      ];
> +    };
> +    manifestAttribute = "linux-aarch64";

This would hinder future attempts at cross-compilation:
```
❯ nix eval -f cross-jetson.nix cudaPackages.cuda_nvcc.manifestAttribute
"linux-aarch64"
❯ nix eval -f cross-jetson.nix buildPackages.cudaPackages.cuda_nvcc.manifestAttribute
"linux-aarch64"
```
Expected: "linux-aarch64", "linux-x86_64"

Consequence (watch out, I could be wrong about everything):

1. We should always choose a tag (linux-x86_64, linux-aarch64, linux-sbsa) that is compatible with the current `hostPlatform.system`
2. For the CUDA libraries that come with PTX text (e.g. libcublas) we should choose, among host-compatible tags, one that ships all of the requested cuda capabilities. If there isn't one, we should mark the package broken. We should not mark nvcc as broken
```
# cross-jetson.nix
(import ./. {
  config.allowUnfree = true;
  config.cudaSupport = true;
  config.cudaCapabilities = [ "7.2" ];
  # config.cudaCapabilities = [ "8.6" ];
  overlays = [ (final: prev: { cudaPackages = prev.cudaPackages_jetson; }) ];
}).pkgsCross.aarch64-multiplatfor
```
PoC: https://github.com/SomeoneSerge/nixpkgs/pull/4
