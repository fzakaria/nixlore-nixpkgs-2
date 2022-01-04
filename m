From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bird-lg : add package and create service
Date: Tue, 04 Jan 2022 22:15:26 +0000
Message-ID: <153481.rc778423495@nixpkgs.nixlore.dev>
In-Reply-To: <153481.patch.0f63bd3ba84c@nixpkgs.nixlore.dev>
References: <153481@nixpkgs.nixlore.dev> <153481.patch.0f63bd3ba84c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153481#discussion_r778423495
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bird-lg.nix b/nixos/modules/services/networking/bird-lg.nix
> @@ -0,0 +1,138 @@
> [...]
> +        after = [ "network.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +        description = "Bird Looking Glass Frontend Webserver";
> +        serviceConfig = {
> +          Type = "simple";
> +          Restart = "on-failure";
> +          ExecStart = ''
> +            ${cfg.frontend.package}/bin/frontend --servers ${concatStringsSep "," cfg.frontend.servers } --domain ${cfg.frontend.domain} --listen ${cfg.frontend.listenAddress} --proxy-port ${toString cfg.frontend.proxyPort} ${cfg.frontend.extraArgs}

I feel that `-title-brand` and `-navbar-brand` might be relevant too.
