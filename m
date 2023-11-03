From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add wireguard to boot kernel modules
Date: Fri, 03 Nov 2023 12:15:30 +0000
Message-ID: <254259.rc1381587245@nixpkgs.nixlore.dev>
In-Reply-To: <254259.patch.17283881e385@nixpkgs.nixlore.dev>
References: <254259@nixpkgs.nixlore.dev> <254259.patch.17283881e385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254259#discussion_r1381587245
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -577,6 +577,7 @@ in
>          }) all_peers;
>  
>      boot.extraModulePackages = optional (versionOlder kernel.kernel.version "5.6") kernel.wireguard;
> +    boot.kernelModules = optional (config.security.lockKernelModules) "wireguard";

```suggestion
    boot.kernelModules = [ "wireguard" ];
```
Is there a downside to always loading the kernel module? As I understand it, it will be loaded as the service starts anyways..
