From: "hydrogenoxide" <hydrogenoxide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: make kernel packages overridable
Date: Tue, 16 May 2023 10:11:14 +0000
Message-ID: <230498.rc1194936979@nixpkgs.nixlore.dev>
In-Reply-To: <230498.patch.cfe5a79639c8@nixpkgs.nixlore.dev>
References: <230498@nixpkgs.nixlore.dev> <230498.patch.cfe5a79639c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230498#discussion_r1194936979
X-GitHub-Login: hydrogenoxide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/stable.nix b/pkgs/os-specific/linux/zfs/stable.nix
> @@ -0,0 +1,26 @@
> [...]
> +  kernelCompatible =
> +    if stdenv'.isx86_64
> +    then kernel.kernelOlder "6.3"
> +    else kernel.kernelOlder "6.2";
> +  latestCompatibleLinuxPackages =
> +    if stdenv'.isx86_64
> +    then linuxKernel.packages.linux_6_1
> +    else linuxKernel.packages.linux_6_2;

Did you intentionally flip the then and else? I'm currently using zfs with kernel 6.2 and this would mean a downgrade to 6.1 for me.
