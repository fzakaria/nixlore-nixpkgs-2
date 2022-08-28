From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: additional config options
Date: Sun, 28 Aug 2022 15:57:21 +0000
Message-ID: <188273.rc956748937@nixpkgs.nixlore.dev>
In-Reply-To: <188273.patch.849c40b5f507@nixpkgs.nixlore.dev>
References: <188273@nixpkgs.nixlore.dev> <188273.patch.849c40b5f507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188273#discussion_r956748937
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
> @@ -35,6 +35,38 @@ in
> [...]
> +
> +      configFile = mkOption {
> +        type = types.nullOr types.path;
> +        default = null;
> +        description = lib.mdDoc ''
> +          Path to default Klipper config.
> +        '';
> +      };

```suggestion
      configFile = mkOption {
        type = types.nullOr types.path;
        default = if cfg.mutableConfig then "/var/lib/klipper/printer.cfg else "/etc/klipper.cfg";
        description = lib.mdDoc ''
          Path to default Klipper config.
        '';
      };
```
