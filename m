From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos: turn vmWithBootLoader into option (`nixos-rebuild build-vm`)
Date: Fri, 17 Dec 2021 12:55:49 +0000
Message-ID: <151082.rc771373567@nixpkgs.nixlore.dev>
In-Reply-To: <151082.patch.9fd9c617a9c8@nixpkgs.nixlore.dev>
References: <151082@nixpkgs.nixlore.dev> <151082.patch.9fd9c617a9c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151082#discussion_r771373567
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
> @@ -92,7 +92,7 @@ in withWarnings {
>  
>    # Merge the option definitions in all modules, forming the full
>    # system configuration.
> -  inherit (nixosWithUserModules) config options _module type;
> +  inherit (nixosWithUserModules) config options _module type extendModules;

Since this is the whole attrset, maybe just `nixosWithUserModules // { ... }` ?
