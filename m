From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uptime-kuma: init package and module
Date: Wed, 21 Sep 2022 04:00:54 +0000
Message-ID: <189807.rc976011629@nixpkgs.nixlore.dev>
In-Reply-To: <189807.rc975923679@nixpkgs.nixlore.dev>
References: <189807@nixpkgs.nixlore.dev> <189807.rc975923679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189807#discussion_r976011629
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/uptime-kuma.nix b/nixos/modules/services/monitoring/uptime-kuma.nix
> @@ -0,0 +1,108 @@
> [...]
> +    users.users = mkIf (cfg.user == "uptimekuma") {
> +      uptimekuma = {
> +        isSystemUser = true;
> +        group = cfg.group;
> +      };
> +    };
> +
> +    users.groups = mkIf (cfg.group == "uptimekuma") { uptimekuma = { }; };

Yup, but when I tried that I found out that this directory was created after the `preStart`.
