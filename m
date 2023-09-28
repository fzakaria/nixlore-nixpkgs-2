From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 2.1.12 -> 2.1.13
Date: Thu, 28 Sep 2023 12:12:37 +0000
Message-ID: <257755.rc1340036481@nixpkgs.nixlore.dev>
In-Reply-To: <257755.rc1339664121@nixpkgs.nixlore.dev>
References: <257755@nixpkgs.nixlore.dev> <257755.rc1339664121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257755#discussion_r1340036481
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/stable.nix b/pkgs/os-specific/linux/zfs/stable.nix
> @@ -14,10 +14,11 @@ callPackage ./generic.nix args {
>    # check the release notes for compatible kernels
>    kernelCompatible =
>      if stdenv'.isx86_64 || removeLinuxDRM
> -    then kernel.kernelOlder "6.4"
> +    then kernel.kernelOlder "6.6"
>      else kernel.kernelOlder "6.2";
> -  latestCompatibleLinuxPackages = linuxKernel.packages.linux_6_1;
> +  latestCompatibleLinuxPackages = linuxKernel.packages.linux_6_5;

I understand this now that I looked up the module option for removeLinuxDRM. Interestingly #236459 didn't have this logic. Should we maybe just leave it in here moving forward even if 6.5 gets dropped before the next zfs version?
