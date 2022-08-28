From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: additional config options
Date: Sun, 28 Aug 2022 16:49:42 +0000
Message-ID: <188273.rc956754919@nixpkgs.nixlore.dev>
In-Reply-To: <188273.rc956748730@nixpkgs.nixlore.dev>
References: <188273@nixpkgs.nixlore.dev> <188273.rc956748730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188273#discussion_r956754919
X-GitHub-Login: cab404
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

Yes — people might want to use some other folder. Config file is used as a source file — one that gets copied to `mutableConfigPath` if config is mutable, or to `/etc/klipper.cfg` if it is immutable.
