From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ch9344: init at 1.9
Date: Tue, 07 Mar 2023 09:43:58 +0000
Message-ID: <219911.rc1127600938@nixpkgs.nixlore.dev>
In-Reply-To: <219911.rc1127303611@nixpkgs.nixlore.dev>
References: <219911@nixpkgs.nixlore.dev> <219911.rc1127303611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219911#discussion_r1127600938
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ch9344/default.nix b/pkgs/os-specific/linux/ch9344/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  patches = lib.optionals (lib.versionAtLeast kernel.modDirVersion "6.1") [
> +    # https://github.com/torvalds/linux/commit/a8c11c1520347be74b02312d10ef686b01b525f1
> +    ./fix-incompatible-pointer-types.patch
> +  ];
> +
> +  sourceRoot = "${src.name}/driver";
> +  hardeningDisable = [ "pic" ];

I took that line from [here](https://nixos.wiki/wiki/Linux_kernel#Developing_out-of-tree_kernel_modules), which says:
```
For kernel modules it is necessary to disable pic in compiler hardenings as the kernel need different compiler flags. 
```

So it sounds to me that this is required and expected when creating a package for out-of-tree modules. For reference I use `r8125` package as the starting point and that package contains the same line without any comment. Same for a few other kernel modules (exfat, rtl8*) that I just checked right now.

Please let me know if you still think some explanation is needed here.
