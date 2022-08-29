From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: additional config options
Date: Mon, 29 Aug 2022 03:09:43 +0000
Message-ID: <188273.rc956858405@nixpkgs.nixlore.dev>
In-Reply-To: <188273.rc956748730@nixpkgs.nixlore.dev>
References: <188273@nixpkgs.nixlore.dev> <188273.rc956748730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188273#discussion_r956858405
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

Well, we can use `mutableConfigFolder` instead of gcode/config paths and just use default names in it always. 
But I didn't see any reason to do so.

And keep in mind that this PR has two separable functionalities really — one is an ability to specify `configFile` instead of `settings`; the other one is a way to store config in a mutable directory. 
I can technically make two separate PRs for those, but still.
