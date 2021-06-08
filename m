From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frr: init at 7.5.1
Date: Tue, 08 Jun 2021 02:10:04 +0000
Message-ID: <124506.rc647058623@nixpkgs.nixlore.dev>
In-Reply-To: <124506.rc647055170@nixpkgs.nixlore.dev>
References: <124506@nixpkgs.nixlore.dev> <124506.rc647055170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124506#discussion_r647058623
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frr.nix b/nixos/modules/services/networking/frr.nix
> @@ -0,0 +1,186 @@
> [...]
> +        frrService = service:
> +          let
> +            scfg = cfg.${service};
> +            daemon = daemonName service;
> +          in
> +            nameValuePair daemon ({
> +              wantedBy = [ "multi-user.target" ];
> +              restartTriggers = [ (configFile service) ];

Routing daemons are really stateful beasts. If handled wrongly they interrupt production traffic, that's usually not a great spot to be in.
