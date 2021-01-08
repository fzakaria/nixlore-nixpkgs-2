From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etc: pass data via json to the build to avoid whitespace issues
Date: Fri, 08 Jan 2021 19:16:50 +0000
Message-ID: <108779.rc554141408@nixpkgs.nixlore.dev>
In-Reply-To: <108779.patch.db0248c47bc9@nixpkgs.nixlore.dev>
References: <108779@nixpkgs.nixlore.dev> <108779.patch.db0248c47bc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108779#discussion_r554141408
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
> @@ -6,22 +6,19 @@ with lib;
>  
>  let
>  
> -  etc' = filter (f: f.enable) (attrValues config.environment.etc);
> +  etc' = lib.filter (f: f.enable) (lib.attrValues config.environment.etc);

The `lib.` is an unnecessary addition, since this file uses `with lib;` at the very top already (line 5).

```suggestion
  etc' = filter (f: f.enable) (attrValues config.environment.etc);
```
