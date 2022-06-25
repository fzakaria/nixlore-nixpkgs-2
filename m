From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/go-camo: init
Date: Sat, 25 Jun 2022 23:14:26 +0000
Message-ID: <179034.rc906733702@nixpkgs.nixlore.dev>
In-Reply-To: <179034.rc906710259@nixpkgs.nixlore.dev>
References: <179034@nixpkgs.nixlore.dev> <179034.rc906710259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179034#discussion_r906733702
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/go-camo.nix b/nixos/modules/services/networking/go-camo.nix
> @@ -0,0 +1,52 @@
> [...]
> +      description = "Remaining options passed to the go-camo command";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.go-camo = {
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig.ExecStart = "${pkgs.go-camo}/bin/go-camo ${cfg.addressPort} ${cfg.key} ${cfg.sslListen} ${cfg.sslKey} ${cfg.sslCert} ${cfg.extraOptions}";

Extra options? Yes.
All options? The key is required so there's always at least one.
