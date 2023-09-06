From: "dstengele" <dstengele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeronsd: init module and package
Date: Wed, 06 Sep 2023 23:23:15 +0000
Message-ID: <253610.rc1317922886@nixpkgs.nixlore.dev>
In-Reply-To: <253610.rc1317181072@nixpkgs.nixlore.dev>
References: <253610@nixpkgs.nixlore.dev> <253610.rc1317181072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253610#discussion_r1317922886
X-GitHub-Login: dstengele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zeronsd.nix b/nixos/modules/services/networking/zeronsd.nix
> @@ -0,0 +1,103 @@
> [...]
> +        wantedBy = [ "multi-user.target" ];
> +        after = [ "network.target" "zerotierone.service" ];
> +        wants = [ "network-online.target" ];
> +
> +        path = [ cfg.package ];
> +
> +        serviceConfig = let
> +          configFile = pkgs.writeText "zeronsd.json" (builtins.toJSON {

`lib.generators.toJSON` generates a JSON string, so I would still have to use `writeText` I think? So there is not relly any benefit afaict.
