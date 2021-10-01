From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prowlarr: init at 0.1.1.978
Date: Fri, 01 Oct 2021 08:11:28 +0000
Message-ID: <136039.rc720039122@nixpkgs.nixlore.dev>
In-Reply-To: <136039.rc706845718@nixpkgs.nixlore.dev>
References: <136039@nixpkgs.nixlore.dev> <136039.rc706845718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136039#discussion_r720039122
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/prowlarr.nix b/nixos/modules/services/misc/prowlarr.nix
> @@ -0,0 +1,73 @@
> [...]
> +        Group = cfg.group;
> +        ExecStart = "${pkgs.prowlarr}/bin/Prowlarr -nobrowser -data='${cfg.dataDir}'";
> +        Restart = "on-failure";
> +      };
> +    };
> +
> +    networking.firewall = mkIf cfg.openFirewall {
> +      allowedTCPPorts = [ 9696 ];

@mweinelt I disagree, for three reasons. One is consistency: the other *arr services all have a version of this option made available to the user if they want to. The second one is discoverability: as a user, if I enable the service, I have no way to know which port I should connect to when first setting-up my proxy/the software. Finally, if someone enables the option, they would know that changing the port in the webui would obviously break their setup.
