From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: init
Date: Tue, 28 Dec 2021 14:01:20 +0000
Message-ID: <152333.rc775922113@nixpkgs.nixlore.dev>
In-Reply-To: <152333.patch.37e759d9c861@nixpkgs.nixlore.dev>
References: <152333@nixpkgs.nixlore.dev> <152333.patch.37e759d9c861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152333#discussion_r775922113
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

```suggestion
        [ "-debug" "-port" "12345" ]
```
it's usually better to have one argument per element, then escape the command line to behave accordingly. otherwise surprising things can happen.
