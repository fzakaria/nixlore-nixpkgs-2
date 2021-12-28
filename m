From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: init
Date: Tue, 28 Dec 2021 14:28:10 +0000
Message-ID: <152333.rc775933511@nixpkgs.nixlore.dev>
In-Reply-To: <152333.rc775922113@nixpkgs.nixlore.dev>
References: <152333@nixpkgs.nixlore.dev> <152333.rc775922113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152333#discussion_r775933511
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/webhook.nix b/nixos/modules/services/web-servers/webhook.nix
> @@ -0,0 +1,91 @@
> [...]
> +      type = with types; listOf package;
> +    };
> +
> +    extraOptions = mkOption {
> +      default = [ "-verbose" ];
> +      description = "Which flags to append to the command";
> +      example = literalExpression ''
> +        [ "-debug" "-port 12345" ]

each individual list will retain its order, but different lists may be concatenated in any order. if order is important there's `mkOrder`/`mkBefore`/`mkAfter` to ensure proper ordering
