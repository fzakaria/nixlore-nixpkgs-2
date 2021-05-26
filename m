From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Wed, 26 May 2021 19:53:29 +0000
Message-ID: <124435.rc640076701@nixpkgs.nixlore.dev>
In-Reply-To: <124435.patch.2aeea08ccb44@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.patch.2aeea08ccb44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r640076701
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-conduit.nix b/nixos/modules/services/misc/matrix-conduit.nix
> @@ -0,0 +1,220 @@
> [...]
> +        documentation = [ "https://gitlab.com/famedly/conduit/" ];
> +        wantedBy = [ "multi-user.target" ];
> +        environment = lib.mkMerge ([
> +          { CONDUIT_CONFIG = configFile; }
> +          cfg.extraEnvironment
> +        ]);
> +        serviceConfig = {
> +          DynamicUser = true;

Can you add a `User=conduit` line here? This will only change the display user name and not actually create/use a user of that name. This is helpful for debugging.
