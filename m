From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_3: drop as EOL
Date: Wed, 26 Jul 2023 15:08:13 +0000
Message-ID: <244883.rc1275119198@nixpkgs.nixlore.dev>
In-Reply-To: <244883.rc1271339307@nixpkgs.nixlore.dev>
References: <244883@nixpkgs.nixlore.dev> <244883.rc1271339307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244883#discussion_r1275119198
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/unstable.nix b/pkgs/os-specific/linux/zfs/unstable.nix
> @@ -11,17 +11,11 @@ let
> [...]
>    kernelCompatible = if stdenv'.isx86_64 || removeLinuxDRM
>      then kernel.kernelOlder "6.4"
>      else kernel.kernelOlder "6.2";
> 
> -  latestCompatibleLinuxPackages = if stdenv'.isx86_64 || removeLinuxDRM then
> -    linuxKernel.packages.linux_6_3
> -  else
> -    linuxKernel.packages.linux_6_1;

Sometimes the kernel module works already as the needed compat patches are in the release already, but then you are basically running an unsupported kernel. If that is a problem for most people here I can not say but just assume not, except for businesses maybe. But at the end it's still kind of an unsupported setup until the META is updated.

To check what if official supported I mostly click just on the release on GitHub, as it's the very first item.
