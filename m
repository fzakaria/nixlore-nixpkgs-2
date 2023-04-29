From: "vkleen" <vkleen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: strip kernel to avoid reference cycles
Date: Sat, 29 Apr 2023 11:23:30 +0000
Message-ID: <228018.rc1181064026@nixpkgs.nixlore.dev>
In-Reply-To: <228018.rc1181024421@nixpkgs.nixlore.dev>
References: <228018@nixpkgs.nixlore.dev> <228018.rc1181024421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228018#discussion_r1181064026
X-GitHub-Login: vkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -28,7 +28,10 @@ rec {
>  
>        baseConfig = "powernv_defconfig";
>        target = "vmlinux";

This needs to be changed as well but doesn't actually affect the kernel build system. The `target` field is only used by the bootloader install scripts in NixOS, as far as I can tell.
