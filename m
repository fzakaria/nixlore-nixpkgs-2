From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frr: init at 7.5.1
Date: Tue, 08 Jun 2021 18:58:40 +0000
Message-ID: <124506.rc647715854@nixpkgs.nixlore.dev>
In-Reply-To: <124506.rc646544861@nixpkgs.nixlore.dev>
References: <124506@nixpkgs.nixlore.dev> <124506.rc646544861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124506#discussion_r647715854
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frr.nix b/nixos/modules/services/networking/frr.nix
> @@ -0,0 +1,186 @@
> [...]
> +      let
> +        frrService = service:
> +          let
> +            scfg = cfg.${service};
> +            daemon = daemonName service;
> +          in
> +            nameValuePair daemon ({
> +              wantedBy = [ "multi-user.target" ];

But it is common among all units defined, so might as well add it once here. Lists will merge anyway.
