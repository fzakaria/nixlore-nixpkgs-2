From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hylafaxplus: 7.0.4 -> 7.0.5
Date: Mon, 07 Feb 2022 10:34:28 +0000
Message-ID: <158259.rc800518756@nixpkgs.nixlore.dev>
In-Reply-To: <158259.patch.21d6960e995b@nixpkgs.nixlore.dev>
References: <158259@nixpkgs.nixlore.dev> <158259.patch.21d6960e995b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158259#discussion_r800518756
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hylafax/options.nix b/nixos/modules/services/networking/hylafax/options.nix
> @@ -37,15 +35,15 @@ let
>    modemConfigOptions = { name, config, ... }: {
>      options = {
>        name = mkOption {
> -        type = str1;
> +        type = nonEmptyStr;

This seems like a slight semantic change, because `nonEmptyString` also matches strings only containing whitespace, but it's probably fine.
