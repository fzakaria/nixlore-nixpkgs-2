From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: take extraPlugins packageset from package option
Date: Tue, 05 Dec 2023 20:44:21 +0000
Message-ID: <257503.rc1416256713@nixpkgs.nixlore.dev>
In-Reply-To: <257503.patch.4fe5824fc7b2@nixpkgs.nixlore.dev>
References: <257503@nixpkgs.nixlore.dev> <257503.patch.4fe5824fc7b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257503#discussion_r1416256713
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -391,12 +391,11 @@ in
>        };
>  
>        extraPlugins = mkOption {
> -        type = types.listOf types.path;
> -        default = [];
> -        example = literalExpression "with pkgs.postgresql_15.pkgs; [ postgis pg_repack ]";
> +        type = with types; functionTo (listOf path);

```suggestion
        type = with types; coercedTo (listOf path) (path: _ignorePg: path) (functionTo (listOf path));
```

I believe this would be backwards compatible. You could check by temporarily reverting a test and instantiating it.
