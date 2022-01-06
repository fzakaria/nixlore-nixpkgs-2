From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parallels: update support for Parallels Tools
Date: Thu, 06 Jan 2022 01:12:56 +0000
Message-ID: <153665.rc779237781@nixpkgs.nixlore.dev>
In-Reply-To: <153665.patch.ea93ecb476d6@nixpkgs.nixlore.dev>
References: <153665@nixpkgs.nixlore.dev> <153665.patch.ea93ecb476d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153665#discussion_r779237781
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/parallels-guest.nix b/nixos/modules/virtualisation/parallels-guest.nix
> @@ -45,34 +46,36 @@ in
> [...]
>      services.udev.packages = [ prl-tools ];
>  
>      environment.systemPackages = [ prl-tools ];
>  
>      boot.extraModulePackages = [ prl-tools ];
>  
> -    boot.kernelModules = [ "prl_tg" "prl_eth" "prl_fs" "prl_fs_freeze" ];
> +    boot.kernelModules = [ "prl_fs" "prl_fs_freeze" "prl_notifier" "prl_tg" ];

prl_notifier should only be built for aarch64.
