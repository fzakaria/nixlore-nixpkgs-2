From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: add recommended brotli settings
Date: Sun, 04 Dec 2022 14:44:21 +0000
Message-ID: <188002.rc1038982655@nixpkgs.nixlore.dev>
In-Reply-To: <188002.patch.4a7d0140a081@nixpkgs.nixlore.dev>
References: <188002@nixpkgs.nixlore.dev> <188002.patch.4a7d0140a081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188002#discussion_r1038982655
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -422,6 +469,14 @@ in
>          '';
>        };
>  
> +      recommendedBrotliSettings = mkOption {
> +        default = false;
> +        type = types.bool;
> +        description = lib.mdDoc ''
> +          Enable recommended brotli settings.

Can you add here it is required to *add* the brotli module to `additionalModules` ? Otherwise people using nixos-search will get confused.
