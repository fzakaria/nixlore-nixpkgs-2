From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_3: drop as EOL
Date: Wed, 26 Jul 2023 16:31:11 +0000
Message-ID: <244883.rc1275222519@nixpkgs.nixlore.dev>
In-Reply-To: <244883.rc1271339307@nixpkgs.nixlore.dev>
References: <244883@nixpkgs.nixlore.dev> <244883.rc1271339307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244883#discussion_r1275222519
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

I think it's fine to take the risk, I am running ZFS on 6.4.x series for a while and it is fine. 2.2.0 will anyway be a worse ride for many reasons. I will submit a PR to bump to 6.4 and we can proceed with this PR.
