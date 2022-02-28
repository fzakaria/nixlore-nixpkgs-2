From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Mon, 28 Feb 2022 03:00:26 +0000
Message-ID: <162063.rc815550511@nixpkgs.nixlore.dev>
In-Reply-To: <162063.patch.829c611b489f@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev> <162063.patch.829c611b489f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#discussion_r815550511
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -82,27 +83,67 @@ let
> [...]
> +    else if v == true then "${k}\n"
> +    else if v == false then "no${k}\n"
> +    else "${k} ${v}\n";
> +  generateSection = settings: concatStringsSep "" (
> +    (mapAttrsToList generateLine settings)
> +    ++ [
> +        # user and group must be handled together
> +        (if (settings.user or null != null && settings.group or null != null)

Since `user` and `group` have default values this should be equivalent to `settings.user != null` and `settings.group != null`. If you ever need to see if a module option has been defined, you may add `options` to the `{ config, lib, pkgs, ... }:` and use `options.services.logrotate.settings.foo.isDefined`.
