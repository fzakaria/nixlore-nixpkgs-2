From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Fri, 16 Feb 2024 12:21:39 +0000
Message-ID: <251687.rc1492385309@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1431390637@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1431390637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1492385309
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -0,0 +1,213 @@
> [...]
> +      default = false;
> +    };
> +
> +    confinement = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = mdDoc ''
> +        FIXME: Enables 'confinement' (explain what it does?)

`systemd-confinement` is specific to NixOS, where it's a module adding `systemd.services.${service}.confinement.*` options to restrict the Nix store paths available at runtime to `${service}`, using `pkgs.closureInfo`.
https://discourse.nixos.org/t/nixos-policy-regarding-systemd-confinement/18976
