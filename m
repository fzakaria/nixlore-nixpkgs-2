From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: fix define-tag option
Date: Sat, 29 May 2021 14:18:56 +0000
Message-ID: <124799.rc641944193@nixpkgs.nixlore.dev>
In-Reply-To: <124799.patch.6b12cff0b574@nixpkgs.nixlore.dev>
References: <124799@nixpkgs.nixlore.dev> <124799.patch.6b12cff0b574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124799#discussion_r641944193
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -21,7 +21,17 @@ let
> [...]
>  
> -  confFile = pkgs.writeText "unbound.conf" (concatStringsSep "\n" ((mapAttrsToList (toConf "") cfg.settings) ++ [""]));
> +  confNoServer = concatStringsSep "\n" ((mapAttrsToList (toConf "") (builtins.removeAttrs cfg.settings [ "server" ])) ++ [""]);
> +  confServer = concatStringsSep "\n" (mapAttrsToList (toConf "  ") (builtins.removeAttrs cfg.settings.server [ "define-tag" ]));
> +
> +  confFile = pkgs.writeText "unbound.conf" ''
> +    server:
> +    ${optionalString (cfg.settings.server.define-tag != []) ''

tested the changed module, and indentation is incorrect at this point. `define-tag` isn't indented in the generated config, but it works regardless.
