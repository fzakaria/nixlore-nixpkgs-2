From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] `_module.specialArgs` + unit test for nixos/documentation module
Date: Thu, 21 Jul 2022 13:23:13 +0000
Message-ID: <181222.rc926670181@nixpkgs.nixlore.dev>
In-Reply-To: <181222.rc925564327@nixpkgs.nixlore.dev>
References: <181222@nixpkgs.nixlore.dev> <181222.rc925564327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181222#discussion_r926670181
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -327,12 +338,14 @@ in
> [...]
>          ++ optionals cfg.doc.enable [ manual.manualHTML nixos-help ];
> -
> -      services.getty.helpLine = mkIf cfg.doc.enable (
> -          "\nRun 'nixos-help' for the NixOS manual."
> -      );
>      })
>  
> +    (optionalAttrs (options?services.getty) (

I don't like it either actually, but I figured this implementation was less scope-creep-y. I'll move it.
