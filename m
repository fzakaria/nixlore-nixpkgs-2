From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeronsd: init module and package
Date: Wed, 06 Sep 2023 12:07:14 +0000
Message-ID: <253610.rc1317181072@nixpkgs.nixlore.dev>
In-Reply-To: <253610.patch.d093ce26be24@nixpkgs.nixlore.dev>
References: <253610@nixpkgs.nixlore.dev> <253610.patch.d093ce26be24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253610#discussion_r1317181072
X-GitHub-Login: ajs124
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

this could probably just use `lib.generators`
