From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.redis: Fix disabling of RDB persistence.
Date: Tue, 05 Jul 2022 00:49:41 +0000
Message-ID: <180135.rc913310120@nixpkgs.nixlore.dev>
In-Reply-To: <180135.patch.568d2e77f43e@nixpkgs.nixlore.dev>
References: <180135@nixpkgs.nixlore.dev> <180135.patch.568d2e77f43e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180135#discussion_r913310120
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -166,7 +166,9 @@ in {
>              save = mkOption {
>                type = with types; listOf (listOf int);
>                default = [ [900 1] [300 10] [60 10000] ];
> -              description = "The schedule in which data is persisted to disk, represented as a list of lists where the first element represent the amount of seconds and the second the number of changes.";
> +              description = "The schedule in which data is persisted to disk, represented as a list of lists where the first element represent the amount of seconds and the second the number of changes.
> +
> +              If set to the empty list (`[]`) then RDB persistence will be disabled (useful if you are using AOF or don't want any persistence).";

the docs are not markdown unless wrapped in `mdDoc`. to be rendered properly this either needs wrapped or
```suggestion
              If set to the empty list (<literal>[]</literal>) then RDB persistence will be disabled (useful if you are using AOF or don't want any persistence).";
```
