From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/photoprism: init module
Date: Fri, 20 Jan 2023 13:23:22 +0000
Message-ID: <207567.rc1082531134@nixpkgs.nixlore.dev>
In-Reply-To: <207567.patch.fb9e8b9bd4f5@nixpkgs.nixlore.dev>
References: <207567@nixpkgs.nixlore.dev> <207567.patch.fb9e8b9bd4f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207567#discussion_r1082531134
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/photoprism.nix b/nixos/modules/services/web-apps/photoprism.nix
> @@ -0,0 +1,155 @@
> [...]
> +      type = lib.types.port;
> +      default = 2342;
> +      description = lib.mdDoc ''
> +        Web interface port.
> +      '';
> +    };
> +
> +    originalsPath = lib.mkOption {

was this intended to be a mandatory settings? IMO it shouldn't be, but right now the eval fails if it's not set, because the type isn't `nullOr`.
