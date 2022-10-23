From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/garage: init
Date: Sun, 23 Oct 2022 16:38:30 +0000
Message-ID: <190181.rc1002737090@nixpkgs.nixlore.dev>
In-Reply-To: <190181.rc997577510@nixpkgs.nixlore.dev>
References: <190181@nixpkgs.nixlore.dev> <190181.rc997577510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190181#discussion_r1002737090
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
> @@ -0,0 +1,84 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ (pkgs.writeShellScriptBin "garage-manage" ''
> +      export GARAGE_CONFIG_FILE="${configFile}"
> +      exec ${cfg.package}/bin/garage "$@"
> +    '') ]; # For administration

@SuperSandro2000 if I move this module to `services.garage.instances.xxx.`, I can have multi-instances by running N systemd services for Garage
