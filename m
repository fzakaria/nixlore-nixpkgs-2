From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: unlock for 5.15
Date: Thu, 11 Nov 2021 13:21:23 +0000
Message-ID: <145458.rc747493690@nixpkgs.nixlore.dev>
In-Reply-To: <145458.patch.86e057aa5b6b@nixpkgs.nixlore.dev>
References: <145458@nixpkgs.nixlore.dev> <145458.patch.86e057aa5b6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145458#discussion_r747493690
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -226,7 +226,7 @@ in {
>  
>    zfsUnstable = common {
>      # check the release notes for compatible kernels
> -    kernelCompatible = kernel.kernelAtLeast "3.10" && kernel.kernelOlder "5.15";
> +    kernelCompatible = kernel.kernelAtLeast "3.10" && kernel.kernelOlder "5.16";
>      latestCompatibleLinuxPackages = linuxPackages_5_14;

Instead of putting some made-up bogus values, just get rid of the check altogether. (in the same spirit as https://github.com/NixOS/nixpkgs/pull/145483)
```suggestion
    kernelCompatible = true;
    latestCompatibleLinuxPackages = pkgs.linuxPackages_latest;
```
