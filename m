From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: replace extraConfig option with settings option
Date: Fri, 21 Aug 2020 22:42:26 +0000
Message-ID: <95880.rc474999354@nixpkgs.nixlore.dev>
In-Reply-To: <95880.patch.2a4426560813@nixpkgs.nixlore.dev>
References: <95880@nixpkgs.nixlore.dev> <95880.patch.2a4426560813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95880#discussion_r474999354
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -11,23 +11,23 @@ let
>        then cfg.package
>        else cfg.package.withPackages (_: cfg.extraPlugins);
>  
> +  toStr = value:
> +    if true == value then "yes"
> +    else if false == value then "no"
> +    else if isString value then "'${value}'"

From https://www.postgresql.org/docs/current/config-setting.html#CONFIG-SETTING-NAMES-VALUES:
> String: In general, enclose the value in single quotes, doubling any single quotes within the value.

```suggestion
    else if isString value then "'${lib.replaceStrings ["'"] ["''"] value}'"
```
