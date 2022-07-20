From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] `_module.specialArgs` + unit test for nixos/documentation module
Date: Wed, 20 Jul 2022 12:47:46 +0000
Message-ID: <181222.rc925564327@nixpkgs.nixlore.dev>
In-Reply-To: <181222.patch.08e6f4574770@nixpkgs.nixlore.dev>
References: <181222@nixpkgs.nixlore.dev> <181222.patch.08e6f4574770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181222#discussion_r925564327
X-GitHub-Login: infinisil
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

I don't like `option ? ` checks if they're avoidable. In this case, how about turning it around: Moving this definition into the getty module directly. Could also condition it on getty being enabled.
