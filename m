From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos: turn vmWithBootLoader into option (`nixos-rebuild build-vm`)
Date: Fri, 17 Dec 2021 13:00:32 +0000
Message-ID: <151082.rc771376621@nixpkgs.nixlore.dev>
In-Reply-To: <151082.rc771372398@nixpkgs.nixlore.dev>
References: <151082@nixpkgs.nixlore.dev> <151082.rc771372398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151082#discussion_r771376621
X-GitHub-Login: roberth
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

Maybe at some point after a long transitioin period. They're canon: `nix-build <nixpkgs/nixos> -A vm` is a thing people do.
