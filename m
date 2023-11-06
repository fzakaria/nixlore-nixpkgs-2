From: "RoGryza" <RoGryza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add wireguard to boot kernel modules
Date: Mon, 06 Nov 2023 09:45:36 +0000
Message-ID: <254259.rc1383024623@nixpkgs.nixlore.dev>
In-Reply-To: <254259.rc1381587245@nixpkgs.nixlore.dev>
References: <254259@nixpkgs.nixlore.dev> <254259.rc1381587245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254259#discussion_r1383024623
X-GitHub-Login: RoGryza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -577,6 +577,7 @@ in
>          }) all_peers;
>  
>      boot.extraModulePackages = optional (versionOlder kernel.kernel.version "5.6") kernel.wireguard;
> +    boot.kernelModules = optional (config.security.lockKernelModules) "wireguard";

I don't think there's any, I just assumed there we preferred dynamic loading since it wasn't in the list before
