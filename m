From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_3: drop as EOL
Date: Tue, 25 Jul 2023 20:38:53 +0000
Message-ID: <244883.rc1274097849@nixpkgs.nixlore.dev>
In-Reply-To: <244883.rc1271339307@nixpkgs.nixlore.dev>
References: <244883@nixpkgs.nixlore.dev> <244883.rc1271339307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244883#discussion_r1274097849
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

2.1.12 and also the 2.2.0rc2 are currently just mentioning 6.3 as highest supported, so merging that as it is would mean to downgrade zfs users if the are using `latestCompatibleLinuxPackages` as kernel package.
edit: but i would expect that 2.2.0 will also support 6.4. From open PRs upstream is currently working on compat patches for 6.5.
edit2: https://github.com/openzfs/zfs/commit/fb344f5aeb7088238f9bd3c2a8507132b702cfed was merged yesterday, so next rc and thus 2.2.0 will have 6.4 support as maximum.
