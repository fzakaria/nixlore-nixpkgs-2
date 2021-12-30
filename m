From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openrgb: init module
Date: Thu, 30 Dec 2021 21:09:06 +0000
Message-ID: <152791.rc776866817@nixpkgs.nixlore.dev>
In-Reply-To: <152791.patch.a2bcf8564d43@nixpkgs.nixlore.dev>
References: <152791@nixpkgs.nixlore.dev> <152791.patch.a2bcf8564d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152791#discussion_r776866817
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/openrgb.nix b/nixos/modules/services/hardware/openrgb.nix
> @@ -0,0 +1,54 @@
> [...]
> +      defaultText = "pkgs.openrgb";
> +      description = "Set version of openrgb package to use.";
> +    };
> +
> +    motherboard = mkOption {
> +      type = types.nullOr (types.enum [ "amd" "intel" ]);
> +      default = null;
> +      defaultText = "null";

defaultText for literals isn't needed, and i'd argue it makes things less maintainable. (even that defaultText *always* makes things less maintainable, but sometimes it's necessary)
