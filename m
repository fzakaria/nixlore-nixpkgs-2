From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.zfs: fix m4 script when not using GCC
Date: Tue, 31 Aug 2021 08:29:31 +0000
Message-ID: <136251.rc699102583@nixpkgs.nixlore.dev>
In-Reply-To: <136251.rc699057224@nixpkgs.nixlore.dev>
References: <136251@nixpkgs.nixlore.dev> <136251.rc699057224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136251#discussion_r699102583
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -47,6 +47,11 @@ let
>  
>        postPatch = optionalString buildKernel ''
>          patchShebangs scripts
> +
> +        # https://github.com/openzfs/zfs/issues/10107
> +        substituteInPlace ./config/kernel.m4 \
> +          --replace "make modules" "make CC=$CC modules"

Done: https://github.com/openzfs/zfs/pull/12525
