From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sun, 11 Feb 2024 04:52:45 +0000
Message-ID: <216245.rc1485462902@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.beea11b99e0e@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.beea11b99e0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1485462902
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/linux-enable-ir-emitter.nix b/nixos/modules/services/misc/linux-enable-ir-emitter.nix
> @@ -0,0 +1,62 @@
> [...]
> +    services.linux-enable-ir-emitter = {
> +      enable = mkEnableOption (mdDoc "") // {
> +        description = mdDoc ''
> +          Whether to enable IR emitter hardware. Designed to be used with the
> +          Howdy facial authentication. After enabling the service, configure
> +          the emitter with `sudo linux-enable-ir-emitter configure`.
> +        '';
> +      };

why the description is added like this is beyond me, regardless  `lib.mdDoc` is is now just an alias and can be safely removed everywhere.
see https://github.com/NixOS/nixpkgs/commit/d36f950d405369abca5144b14a201bc25c4a080a and https://github.com/NixOS/nixpkgs/pull/237557
this goes for every instance but I wont comment on each.
