From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] moonraker: init at unstable-2021-07-18, nixos/moonraker: init
Date: Tue, 20 Jul 2021 01:18:33 +0000
Message-ID: <130617.rc672738850@nixpkgs.nixlore.dev>
In-Reply-To: <130617.patch.5fbdf2ef1f06@nixpkgs.nixlore.dev>
References: <130617@nixpkgs.nixlore.dev> <130617.patch.5fbdf2ef1f06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130617#discussion_r672738850
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/moonraker.nix b/nixos/modules/services/misc/moonraker.nix
> @@ -0,0 +1,141 @@
> [...]
> +    services.moonraker = {
> +      enable = mkEnableOption "Moonraker, an API web server for Klipper";
> +
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.moonraker;
> +        description = "The Moonraker package.";
> +      };

The package setting is mostly for places where there can realistically be multiple co-existing packages in `nixpkgs` that serve the same function (e.g. multiple versions of samba).

I don't think this is the case for Moonraker, we only have one package for it. If users want they can still override it with an overlay.
