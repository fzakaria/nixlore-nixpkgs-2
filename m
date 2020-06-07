From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Sun, 07 Jun 2020 20:49:39 +0000
Message-ID: <89572.rc436400468@nixpkgs.nixlore.dev>
In-Reply-To: <89572.patch.52f673320339@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.patch.52f673320339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r436400468
X-GitHub-Login: aanderse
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

Is this a custom file format, or can it fit into one of our existing `generator` implementation? If we don't have a `generator` implementation for this format... should we include one in `lib`?
