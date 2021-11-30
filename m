From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: introduce several new options
Date: Tue, 30 Nov 2021 13:19:35 +0000
Message-ID: <147973.rc759269611@nixpkgs.nixlore.dev>
In-Reply-To: <147973.rc758917440@nixpkgs.nixlore.dev>
References: <147973@nixpkgs.nixlore.dev> <147973.rc758917440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147973#discussion_r759269611
X-GitHub-Login: aanderse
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

Thanks for catching that!
