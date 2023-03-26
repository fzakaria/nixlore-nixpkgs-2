From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: enable multiple proxyCachePath support
Date: Sun, 26 Mar 2023 17:14:42 +0000
Message-ID: <223085.rc1148598390@nixpkgs.nixlore.dev>
In-Reply-To: <223085.patch.8a289bcc7995@nixpkgs.nixlore.dev>
References: <223085@nixpkgs.nixlore.dev> <223085.patch.8a289bcc7995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223085#discussion_r1148598390
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -796,10 +803,10 @@ in
> [...]
>  
> -      proxyCache = mkOption {
> -        type = types.submodule {
> +      proxyCachePath = mkOption {
> +        type = types.attrsOf (types.submodule ({ ... }: {
>            options = {
> -            enable = mkEnableOption (lib.mdDoc "Enable proxy cache");
> +            enable = mkEnableOption (lib.mdDoc "Enable configure the path and other parameters of a cache");

```suggestion
            enable = mkEnableOption (lib.mdDoc "this proxy cache path entry");
```
