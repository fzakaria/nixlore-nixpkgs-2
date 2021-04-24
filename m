From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/radicale: add settings option
Date: Sat, 24 Apr 2021 16:24:54 +0000
Message-ID: <120440.rc619679217@nixpkgs.nixlore.dev>
In-Reply-To: <120440.rc619571093@nixpkgs.nixlore.dev>
References: <120440@nixpkgs.nixlore.dev> <120440.rc619571093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120440#discussion_r619679217
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/radicale.nix b/nixos/modules/services/networking/radicale.nix
> @@ -3,10 +3,30 @@
>  with lib;
>  
>  let
> -
>    cfg = config.services.radicale;
>  
> -  confFile = pkgs.writeText "radicale.conf" cfg.config;
> +  format = let

> No no I mean: can we actually format the IPs as we claim? The nixos (integration) test just covers one case as far as I can see. I would love to have a few tests. One case for each of the permissible input values.

Wouldn't we have to put the generator in `lib/` for that? I honestly don't think unit tests are needed for such a simple thing as `concatStringsSep ", "`.
