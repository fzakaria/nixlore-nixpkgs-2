From: "jdreaver" <jdreaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prowlarr: init at 0.1.1.978
Date: Sun, 12 Sep 2021 14:53:49 +0000
Message-ID: <136039.rc706849582@nixpkgs.nixlore.dev>
In-Reply-To: <136039.rc706845718@nixpkgs.nixlore.dev>
References: <136039@nixpkgs.nixlore.dev> <136039.rc706845718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136039#discussion_r706849582
X-GitHub-Login: jdreaver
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

It looks to me that all of the *arr apps (sonarr, radarr, prowlarr, etc) are currently configured _only_ with their UIs. I have a personal TODO item to figure out how to configure them with nix. They are C# apps that either use XML or SQLite (or something else, I can't remember off the top of my head), so we'll have to figure out how to inject our configuration into a format usable by those apps.

TL;DR: no, this isn't currently configurable easily outside of the prowlarr UI.
