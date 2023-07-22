From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_3: drop as EOL
Date: Sat, 22 Jul 2023 20:30:28 +0000
Message-ID: <244883.rc1271339625@nixpkgs.nixlore.dev>
In-Reply-To: <244883.rc1271339307@nixpkgs.nixlore.dev>
References: <244883@nixpkgs.nixlore.dev> <244883.rc1271339307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244883#discussion_r1271339625
X-GitHub-Login: RaitoBezarius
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

It works, please keep the if and just put 6_4 instead of 6_3.
