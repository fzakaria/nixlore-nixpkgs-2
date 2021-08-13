From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/libreddit: service hardening and test
Date: Fri, 13 Aug 2021 15:05:57 +0000
Message-ID: <133771.rc688584995@nixpkgs.nixlore.dev>
In-Reply-To: <133771.rc688581926@nixpkgs.nixlore.dev>
References: <133771@nixpkgs.nixlore.dev> <133771.rc688581926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133771#discussion_r688584995
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/libreddit.nix b/nixos/modules/services/misc/libreddit.nix
> @@ -56,6 +56,31 @@ in
>            AmbientCapabilities = lib.mkIf (cfg.port < 1024) [ "CAP_NET_BIND_SERVICE" ];
>            Restart = "on-failure";
>            RestartSec = "2s";
> +          # Hardening
> +          CapabilityBoundingSet = if (cfg.port < 1024) then [ "CAP_NET_BIND_SERVICE" ] else [ "" ];

> If this option is not used, the capability bounding set is not modified on process execution, hence no limits on the capabilities of the process are enforced.
>
> -- https://www.freedesktop.org/software/systemd/man/systemd.exec.html#Capabilities

I believe that with `lib.optional`, the option will not be defined and capabilities will not be changed.
