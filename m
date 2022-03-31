From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tahoe: support all storage config with a freeform module
Date: Thu, 31 Mar 2022 18:00:43 +0000
Message-ID: <166601.rc839884322@nixpkgs.nixlore.dev>
In-Reply-To: <166601.patch.b92629cc6cd1@nixpkgs.nixlore.dev>
References: <166601@nixpkgs.nixlore.dev> <166601.patch.b92629cc6cd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166601#discussion_r839884322
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/tahoe.nix b/nixos/modules/services/network-filesystems/tahoe.nix
> @@ -128,14 +131,35 @@ in
> [...]
> +
> +                  };
> +                  # Support arbitrary other settings to allow full
> +                  # configurability.
> +                  settings = lib.mkOption {
> +                    description = "Contents of the [storage] section of tahoe.cfg";
> +                    type = submodule {
> +                      freeformType = with lib.types; attrsOf str;

There are other types - in particular booleans - but I don't know how to allow non-string values without special-casing each non-string option.

So this requires configuration like `"expire.enabled" = "true"` instead of `"expire.enabled" = true`.

:shrug:
