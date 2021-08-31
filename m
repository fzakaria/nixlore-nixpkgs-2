From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.zfs: fix m4 script when not using GCC
Date: Tue, 31 Aug 2021 07:27:45 +0000
Message-ID: <136251.rc699057224@nixpkgs.nixlore.dev>
In-Reply-To: <136251.patch.5280cdee8d6c@nixpkgs.nixlore.dev>
References: <136251@nixpkgs.nixlore.dev> <136251.patch.5280cdee8d6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136251#discussion_r699057224
X-GitHub-Login: Mic92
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

Can you also try to make this patch upstream?
