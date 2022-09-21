From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uptime-kuma: init package and module
Date: Wed, 21 Sep 2022 03:43:25 +0000
Message-ID: <189807.rc976005529@nixpkgs.nixlore.dev>
In-Reply-To: <189807.rc975923679@nixpkgs.nixlore.dev>
References: <189807@nixpkgs.nixlore.dev> <189807.rc975923679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189807#discussion_r976005529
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

I need to create the folder before the `preStart`, then how do I create the folder not knowing the user ? (Maybe _I_ am missing something).
If I am not mistaken, the `StateDirectory` is create after the `preStart`, which is a problem here.
