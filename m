From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP]: initrd: Use systemd
Date: Fri, 09 Jul 2021 22:54:43 +0000
Message-ID: <120015.rc667245881@nixpkgs.nixlore.dev>
In-Reply-To: <120015.patch.cad9847a422f@nixpkgs.nixlore.dev>
References: <120015@nixpkgs.nixlore.dev> <120015.patch.cad9847a422f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120015#discussion_r667245881
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -917,5 +917,17 @@ in
>      boot.initrd.postDeviceCommands = commonFunctions + preCommands + concatStrings (mapAttrsToList openCommand postLVM) + postCommands;
>  
>      environment.systemPackages = [ pkgs.cryptsetup ];
> +
> +    boot.initrd.emergencyPackages = [ pkgs.cryptsetup ];

Can we now remove cryptsetup from systemPackages?
