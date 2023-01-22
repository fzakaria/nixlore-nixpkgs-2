From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/uptime-kuma: add ping in path
Date: Sun, 22 Jan 2023 17:14:46 +0000
Message-ID: <212001.rc1083508509@nixpkgs.nixlore.dev>
In-Reply-To: <212001.rc1083499671@nixpkgs.nixlore.dev>
References: <212001@nixpkgs.nixlore.dev> <212001.rc1083499671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212001#discussion_r1083508509
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/uptime-kuma.nix b/nixos/modules/services/monitoring/uptime-kuma.nix
> @@ -48,7 +48,7 @@ in
>        after = [ "network.target" ];
>        wantedBy = [ "multi-user.target" ];
>        environment = cfg.settings;
> -      path = lib.mkIf cfg.appriseSupport (with pkgs; [ apprise ]);
> +      path = with pkgs; [ unixtools.ping ] ++ (if cfg.appriseSupport then [ apprise ] else [ ]);

Thanks, done :)
