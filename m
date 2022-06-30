From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prl-tools: 12.2.1-41615 -> 17.1.4-51567
Date: Thu, 30 Jun 2022 13:36:19 +0000
Message-ID: <179582.rc911036553@nixpkgs.nixlore.dev>
In-Reply-To: <179582.patch.f41fc22111e9@nixpkgs.nixlore.dev>
References: <179582@nixpkgs.nixlore.dev> <179582.patch.f41fc22111e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179582#discussion_r911036553
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/parallels-guest.nix b/nixos/modules/virtualisation/parallels-guest.nix
> @@ -44,50 +45,32 @@ in
> [...]
>  
>      environment.systemPackages = [ prl-tools ];
>  
>      boot.extraModulePackages = [ prl-tools ];
>  
> -    boot.kernelModules = [ "prl_tg" "prl_eth" "prl_fs" "prl_fs_freeze" ];
> +    boot.kernelModules = [ "prl_fs" "prl_fs_freeze" "prl_tg" ]
> +                         ++ optional (pkgs.stdenv.hostPlatform.system == "aarch64-linux") "prl_notifier";

```suggestion
      ++ optional (pkgs.stdenv.hostPlatform.system == "aarch64-linux") "prl_notifier";
```
