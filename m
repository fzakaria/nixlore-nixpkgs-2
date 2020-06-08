From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Mon, 08 Jun 2020 13:14:48 +0000
Message-ID: <89572.rc436688285@nixpkgs.nixlore.dev>
In-Reply-To: <89572.rc436399968@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.rc436399968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r436688285
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -6,41 +6,113 @@ let
> [...]
> -  '';
> +  settingsSubmodule = let
> +    validConfigTypes = with types; either int (either str (either bool float));
> +  in {
> +    options = {
> +      server = mkOption {
> +        type = with types; attrsOf (nullOr (either validConfigTypes (listOf validConfigTypes)));
> +        default = {

After some more reflection, I also set `auto-trust-anchor-file` with `mkDefault`.
