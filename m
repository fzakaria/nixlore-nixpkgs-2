From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: more defaultText for options
Date: Wed, 08 Dec 2021 20:35:21 +0000
Message-ID: <148785.rc765226133@nixpkgs.nixlore.dev>
In-Reply-To: <148785.rc765214205@nixpkgs.nixlore.dev>
References: <148785@nixpkgs.nixlore.dev> <148785.rc765214205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148785#discussion_r765226133
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
> @@ -493,6 +498,7 @@ in {
>            revokedDir = mkOption {
>              type = types.path;
>              default = "${config.baseDirectory}/revoked";
> +            defaultText = literalExpression ''"''${baseDirectory}/revoked"'';

On one hand I agree that this can be done in a separate PR. But on the other hand, doing this in the same one will be much easier regarding merge conflicts and making sure nothing was forgotten.
