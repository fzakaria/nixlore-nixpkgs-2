From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: postfix: refactored tls certificate configuration
Date: Sun, 23 May 2021 11:31:19 +0000
Message-ID: <89178.rc637531395@nixpkgs.nixlore.dev>
In-Reply-To: <89178.patch.a27789287831@nixpkgs.nixlore.dev>
References: <89178@nixpkgs.nixlore.dev> <89178.patch.a27789287831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89178#discussion_r637531395
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -466,22 +466,18 @@ in
> [...]
> -      };
> -
> -      sslKey = mkOption {
> -        type = types.str;
> -        default = "";
> -        description = "SSL key to use.";
> +      tlsChainFiles = mkOption {
> +        type = types.nullOr (types.listOf types.str);

```suggestion
        type = types.nullOr (types.listOf types.path);
```
