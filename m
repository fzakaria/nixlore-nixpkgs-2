From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix splicing in overrideAttrs
Date: Fri, 16 Dec 2022 19:01:02 +0000
Message-ID: <201734.rc1051067719@nixpkgs.nixlore.dev>
In-Reply-To: <201734@nixpkgs.nixlore.dev>
References: <201734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201734#discussion_r1051067719
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -19,9 +19,9 @@ let
>        ff = f origArgs;
>        overrideWith = newArgs: origArgs // (if pkgs.lib.isFunction newArgs then newArgs origArgs else newArgs);
>      in
> -      if builtins.isAttrs ff then (ff // {
> +      if builtins.isAttrs ff then ff.overrideAttrs (previousAttrs: { passthru = (previousAttrs.passthru or {}) // {

For performance, it'd be better to `composeExtensions` (or similar) this to the `origArgs`. That way we don't evaluate all python packages twice.
