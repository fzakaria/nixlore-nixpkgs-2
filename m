From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 2.1.0 -> unstable-2021-08-30
Date: Tue, 31 Aug 2021 16:01:42 +0000
Message-ID: <136299.rc699468346@nixpkgs.nixlore.dev>
In-Reply-To: <136299.patch.19ea42a1f6dc@nixpkgs.nixlore.dev>
References: <136299@nixpkgs.nixlore.dev> <136299.patch.19ea42a1f6dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136299#discussion_r699468346
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -210,13 +210,14 @@ in {
> [...]
>      # check the release notes for compatible kernels
> -    kernelCompatible = kernel.kernelAtLeast "3.10" && kernel.kernelOlder "5.14";
> +    kernelCompatible = kernel.kernelAtLeast "3.10" && kernel.kernelOlder "5.15";
>      latestCompatibleLinuxPackages = linuxPackages_5_13;
>  
>      # this package should point to a version / git revision compatible with the latest kernel release
> -    version = "2.1.0";
> +    version = "unstable-2021-08-30";

Personally I'd use
```suggestion
    version = "2.1.0+git20210830.${builtins.substring 0 7 rev}";
```
but that is of course just a matter of taste. I don't think there are any rigid guidelines in nixpkgs regarding naming of Git revisions.
