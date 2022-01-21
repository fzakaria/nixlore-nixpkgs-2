From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: fix port option
Date: Fri, 21 Jan 2022 15:08:03 +0000
Message-ID: <156004.rc789736553@nixpkgs.nixlore.dev>
In-Reply-To: <156004.patch.32368f32d164@nixpkgs.nixlore.dev>
References: <156004@nixpkgs.nixlore.dev> <156004.patch.32368f32d164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156004#discussion_r789736553
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -102,7 +106,7 @@ in {
>              bind = mkOption {
>                type = with types; nullOr str;
>                default = if name == "" then "127.0.0.1" else null;
> -              defaultText = "127.0.0.1 or null if name != \"\"";
> +              defaultText = "127.0.0.1 if name == "", null otherwise";

```suggestion
              defaultText = literalExpression ''if name == "" then "127.0.0.1" else null'';
```
