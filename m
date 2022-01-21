From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: fix port option
Date: Fri, 21 Jan 2022 15:07:15 +0000
Message-ID: <156004.rc789735957@nixpkgs.nixlore.dev>
In-Reply-To: <156004.patch.32368f32d164@nixpkgs.nixlore.dev>
References: <156004@nixpkgs.nixlore.dev> <156004.patch.32368f32d164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156004#discussion_r789735957
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -87,8 +87,12 @@ in {
>  
>              port = mkOption {
>                type = types.port;
> -              default = 6379;
> -              description = "The port for Redis to listen to.";
> +              default = if name == "" then 6379 else 0;
> +              defaultText = "6379 if name == "", 0 otherwise";

```suggestion
              defaultText = literalExpression ''if name == "" then 6379 else 0'';
```
