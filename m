From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.zfs: use kernel's stdenv
Date: Thu, 02 Sep 2021 08:46:06 +0000
Message-ID: <136446.rc700879971@nixpkgs.nixlore.dev>
In-Reply-To: <136446.patch.ab1d85c0b139@nixpkgs.nixlore.dev>
References: <136446@nixpkgs.nixlore.dev> <136446.patch.ab1d85c0b139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136446#discussion_r700879971
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -26,6 +26,8 @@ let
>    buildKernel = any (n: n == configFile) [ "kernel" "all" ];
>    buildUser = any (n: n == configFile) [ "user" "all" ];
>  
> +  stdenv' = if kernel == null then stdenv else kernel.stdenv;

Maybe add a comment what this fixes as it is non-obvious.
