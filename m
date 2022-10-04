From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zfs:_2.1.5_=E2=86=92_2.1.6?=
Date: Tue, 04 Oct 2022 01:23:27 +0000
Message-ID: <194320.rc986356786@nixpkgs.nixlore.dev>
In-Reply-To: <194320.patch.b3de4bbd1106@nixpkgs.nixlore.dev>
References: <194320@nixpkgs.nixlore.dev> <194320.patch.b3de4bbd1106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194320#discussion_r986356786
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -216,13 +216,14 @@ in {
> [...]
> -    latestCompatibleLinuxPackages = linuxPackages_5_15;
> +    kernelCompatible = kernel.kernelOlder "5.20";
> +    latestCompatibleLinuxPackages = linuxPackages_5_19;
>  
>      # this package should point to the latest release.
> -    version = "2.1.5";
> +    version = "2.1.6";
> +    rev = "6a6bd493988c75331deab06e5352a9bed035a87d";

Why do you need this? There's a 2.1.6 tag: https://github.com/openzfs/zfs/releases/tag/zfs-2.1.6
