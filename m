From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: fix define-tag option
Date: Sat, 29 May 2021 15:50:18 +0000
Message-ID: <124799.rc641953577@nixpkgs.nixlore.dev>
In-Reply-To: <124799.rc641944670@nixpkgs.nixlore.dev>
References: <124799@nixpkgs.nixlore.dev> <124799.rc641944670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124799#discussion_r641953577
X-GitHub-Login: pennae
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

either:
```suggestion
      define-tag: ${concatStringsSep " " cfg.settings.server.define-tag}
```

because `define-tag` isn't documented as having this special automatic behaviour, or adding a new option to `settings` to document it instead:

```
server.define-tag = mkOption {
  type = with types; listOf strMatching "[^"\n\r\t ]+" // {
    description = "single-line string without `"`";
  };
  description = "List of unbound tags. Surrounding `"` will be added automatically."
  default = [ ];
  example = [ "local" ];
};
```

both are fine, we just think that it's a possible source of avoidable confusion to have one option treat it's values differently than all others without stating that it does
