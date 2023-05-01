From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netboot: use initialRamdisk and prepend the nix store squashfs
Date: Mon, 01 May 2023 00:10:14 +0000
Message-ID: <228810.rc1181321625@nixpkgs.nixlore.dev>
In-Reply-To: <228810.rc1181309442@nixpkgs.nixlore.dev>
References: <228810@nixpkgs.nixlore.dev> <228810.rc1181309442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228810#discussion_r1181321625
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
> @@ -18,6 +18,10 @@ with lib;
>  
>    };
>  
> +  imports = [
> +     (mkRemovedOptionModule [ "system" "build" "netbootRamdisk" ] "`system.build.netbootRamdisk` was a special initrd for netbooting, it is not necessary to use it as `system.build.initialRamdisk` contains everything you need now and is standard across nixpkgs.")

Ah! Alright, it makes sense.
