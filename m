From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: more defaultText for options
Date: Wed, 08 Dec 2021 20:16:11 +0000
Message-ID: <148785.rc765214205@nixpkgs.nixlore.dev>
In-Reply-To: <148785.patch.1060fefae3a3@nixpkgs.nixlore.dev>
References: <148785@nixpkgs.nixlore.dev> <148785.patch.1060fefae3a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148785#discussion_r765214205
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

The above patch would e.g. allow this:
```suggestion
            defaultText = literalExpression ''"''${${options.baseDirectory}}/revoked"'';
```
This will then show as
```
"${services.neo4j.ssl.policies.<name>.baseDirectory}/revoked"
```
