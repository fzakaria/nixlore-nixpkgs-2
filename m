From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Mon, 19 Sep 2022 10:58:42 +0000
Message-ID: <191171.rc974116920@nixpkgs.nixlore.dev>
In-Reply-To: <191171.rc974002041@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev> <191171.rc974002041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#discussion_r974116920
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -248,45 +244,67 @@ let
> [...]
> +  # purposes and in the hope that they will be used eventually.
> +  # See https://github.com/NixOS/nixpkgs/pull/191171 for an attempt
> +  # to fix this, or mkOptionType in lib/types.nix for more information.
> +  metaTypes = with lib.types; let
> +    /* In `types.nix` there is a `attrs` type but no `list` type. Since those
> +     * are too generic and should not be used under normal circumstances, declare
> +     * the type locally in here.
> +     */

I think the error message should show the actual type, e.g. `list of string`, even if we don't check the "of string" part. In other words just keep the types as they were.
