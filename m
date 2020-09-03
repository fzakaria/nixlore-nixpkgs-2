From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] transmission: use freeformType on settings and various fixes
Date: Thu, 03 Sep 2020 15:13:54 +0000
Message-ID: <96655.rc483055791@nixpkgs.nixlore.dev>
In-Reply-To: <96655.patch.90877765d34c@nixpkgs.nixlore.dev>
References: <96655@nixpkgs.nixlore.dev> <96655.patch.90877765d34c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96655#discussion_r483055791
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -27,45 +32,140 @@ in
> [...]
> +          for documentation of settings not explicitely covered by this module.
>          '';
> +        default = {};
> +        type = types.submodule {
> +          freeformType = with types;
> +            (attrsOf (nullOr (oneOf [str int bool]))) // {
> +              description = "setting option";
> +            };

How about using `pkgs.formats.json` as introduced in https://github.com/NixOS/nixpkgs/pull/75584 instead. If you use its generator you'll also get a nicely formatted json file too.
