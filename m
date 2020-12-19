From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.packages: Make packages overridable
Date: Sat, 19 Dec 2020 08:46:11 +0000
Message-ID: <107044.rc546212404@nixpkgs.nixlore.dev>
In-Reply-To: <107044.patch.b2594c71c248@nixpkgs.nixlore.dev>
References: <107044@nixpkgs.nixlore.dev> <107044.patch.b2594c71c248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107044#discussion_r546212404
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
> @@ -13,6 +13,7 @@ let
>      , version
>      , sha256
>      , extraPatches ? []
> +    , packageOverrides ? (final: prev: {})

Python nowadays also supports `overrideScope'` but it has not been documented yet. My intention is to deprecate this `packageOverrides` because it [does not compose](https://github.com/NixOS/nixpkgs/issues/44426).
