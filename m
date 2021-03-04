From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: 0.18.2 -> 0.19.3
Date: Thu, 04 Mar 2021 10:43:51 +0000
Message-ID: <115025.rc587357711@nixpkgs.nixlore.dev>
In-Reply-To: <115025.rc586933920@nixpkgs.nixlore.dev>
References: <115025@nixpkgs.nixlore.dev> <115025.rc586933920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115025#discussion_r587357711
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -32,35 +44,45 @@ let
> [...]
> +    lib.mapAttrs change grammars;
> +
> +  allGrammars =
> +    linkFarm "grammars"
> +      (lib.attrsets.mapAttrsToList
> +        (name: drv:
> +          {
> +            name = (lib.strings.removePrefix "tree-sitter-" name) + ".so";

Right, I think is doesn't really matter, but now for darwin the extensions will be `.dylib`. I don't have a mac to test it
