From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: fix define-tag option
Date: Sat, 29 May 2021 15:59:33 +0000
Message-ID: <124799.rc641954487@nixpkgs.nixlore.dev>
In-Reply-To: <124799.rc641944670@nixpkgs.nixlore.dev>
References: <124799@nixpkgs.nixlore.dev> <124799.rc641944670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124799#discussion_r641954487
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -21,7 +21,17 @@ let
> [...]
> -  confFile = pkgs.writeText "unbound.conf" (concatStringsSep "\n" ((mapAttrsToList (toConf "") cfg.settings) ++ [""]));
> +  confNoServer = concatStringsSep "\n" ((mapAttrsToList (toConf "") (builtins.removeAttrs cfg.settings [ "server" ])) ++ [""]);
> +  confServer = concatStringsSep "\n" (mapAttrsToList (toConf "  ") (builtins.removeAttrs cfg.settings.server [ "define-tag" ]));
> +
> +  confFile = pkgs.writeText "unbound.conf" ''
> +    server:
> +    ${optionalString (cfg.settings.server.define-tag != []) ''
> +      define-tag: "${concatStringsSep " " cfg.settings.server.define-tag}"

I'll change it to use the `toOption` function that is already defined. You will then be able to define this option with:
```
server.define-tag = ''"local test"'';
```
