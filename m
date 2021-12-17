From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos: turn vmWithBootLoader into option (`nixos-rebuild build-vm`)
Date: Fri, 17 Dec 2021 13:01:41 +0000
Message-ID: <151082.rc771377370@nixpkgs.nixlore.dev>
In-Reply-To: <151082.rc771372398@nixpkgs.nixlore.dev>
References: <151082@nixpkgs.nixlore.dev> <151082.rc771372398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151082#discussion_r771377370
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/default.nix b/nixos/default.nix
> @@ -9,35 +9,14 @@ let
> [...]
>  
>    system = eval.config.system.build.toplevel;
>  
> -  vm = vmConfig.system.build.vm;
> +  vm = eval.config.virtualisation.vmVariant.system.build.vm;
>  
> -  vmWithBootLoader = vmWithBootLoaderConfig.system.build.vm;
> +  vmWithBootLoader = eval.config.virtualisation.vmVariantWithBootLoader.system.build.vm;

Fair, that's a shorthand worth having.
