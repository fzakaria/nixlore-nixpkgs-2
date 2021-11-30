From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: introduce several new options
Date: Tue, 30 Nov 2021 04:13:12 +0000
Message-ID: <147973.rc758917440@nixpkgs.nixlore.dev>
In-Reply-To: <147973.patch.81a67a3353b0@nixpkgs.nixlore.dev>
References: <147973@nixpkgs.nixlore.dev> <147973.patch.81a67a3353b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147973#discussion_r758917440
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -111,82 +66,195 @@ in
> [...]
> +    virtualHosts = mkOption {
> +      type = with types; attrsOf (submodule (import ./vhost-options.nix { inherit cfg; }));
> +      default = {};
> +      example = literalExpression ''
> +        {
> +          "hydra.example.com" = {
> +            serverAliases = [ "www.hydra.example.com" ];
> +            extraConfig = ''''''

wouldn't that end up as `''''` in the final string?
