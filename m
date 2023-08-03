From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zfsUnstable:_2.1.12_=E2=86=92_2.1.13-unstable-2?= =?utf-8?q?023-08-02?=
Date: Thu, 03 Aug 2023 13:36:03 +0000
Message-ID: <246300.rc1283217175@nixpkgs.nixlore.dev>
In-Reply-To: <246300.patch.d687c82885fd@nixpkgs.nixlore.dev>
References: <246300@nixpkgs.nixlore.dev> <246300.patch.d687c82885fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246300#discussion_r1283217175
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/unstable.nix b/pkgs/os-specific/linux/zfs/unstable.nix
> @@ -12,18 +12,19 @@ in
> [...]
>    # check the release notes for compatible kernels
>    kernelCompatible = if stdenv'.isx86_64 || removeLinuxDRM
> -    then kernel.kernelOlder "6.4"
> +    then kernel.kernelOlder "6.5"
>      else kernel.kernelOlder "6.2";
>  
> -  latestCompatibleLinuxPackages = linuxKernel.packages.linux_6_1;
> +  latestCompatibleLinuxPackages = linuxKernel.packages.linux_6_4;

You are not doing the distinction for aarch64, are you?
