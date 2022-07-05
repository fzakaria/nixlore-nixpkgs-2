From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.redis: Fix disabling of RDB persistence.
Date: Tue, 05 Jul 2022 11:43:56 +0000
Message-ID: <180135.rc913701822@nixpkgs.nixlore.dev>
In-Reply-To: <180135.rc913310120@nixpkgs.nixlore.dev>
References: <180135@nixpkgs.nixlore.dev> <180135.rc913310120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180135#discussion_r913701822
X-GitHub-Login: kevincox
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

Confirmed that this renders correctly:

![image](https://user-images.githubusercontent.com/494012/177319976-379967ce-1c7d-4091-a560-919c6bfb8185.png)
