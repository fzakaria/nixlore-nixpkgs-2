From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stargazer: fix route ordering
Date: Sat, 29 Apr 2023 17:16:49 +0000
Message-ID: <228817.rc1181104798@nixpkgs.nixlore.dev>
In-Reply-To: <228817.patch.21c4f1315e7e@nixpkgs.nixlore.dev>
References: <228817@nixpkgs.nixlore.dev> <228817.patch.21c4f1315e7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228817#discussion_r1181104798
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/stargazer.nix b/nixos/modules/services/web-servers/stargazer.nix
> @@ -21,143 +20,174 @@ let
> [...]
> -      description = lib.mdDoc ''
> +      description = mdDoc ''
>          Set to false to disable automatic certificate generation.
>          Use if you want to provide your own certs.
>        '';
>      };
>  
> -    regenCerts = lib.mkOption {

Those cosmetic changes, put them in another commit.

Better yet, undo them. `with lib;` is a plague we should remove from the codebase.
