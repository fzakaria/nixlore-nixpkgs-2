From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Mon, 08 Jun 2020 13:20:33 +0000
Message-ID: <89572.rc436693655@nixpkgs.nixlore.dev>
In-Reply-To: <89572.rc436400468@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.rc436400468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r436693655
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -6,41 +6,113 @@ let
> [...]
> +    (concatStringsSep "\n  " (
> +      ["${clause}:"] ++ (
> +        mapAttrsToList toConf (
> +          filterAttrs (_: v: v != null) conf
> +        )
> +      )));
> +
> +  confFile = pkgs.writeText "unbound.conf" (concatStringsSep "\n" (flatten [

Not that I know of. Maybe someone with more experience can think of one
