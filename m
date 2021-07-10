From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP]: initrd: Use systemd
Date: Sat, 10 Jul 2021 01:05:32 +0000
Message-ID: <120015.rc667268470@nixpkgs.nixlore.dev>
In-Reply-To: <120015.rc667245881@nixpkgs.nixlore.dev>
References: <120015@nixpkgs.nixlore.dev> <120015.rc667245881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120015#discussion_r667268470
X-GitHub-Login: ElvishJerricco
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

Why would this mean that? This only governs the packages available on PATH in initrd in case you go to emergency/rescue mode in stage 1
