From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker: module init
Date: Tue, 07 Mar 2023 09:39:47 +0000
Message-ID: <219906.rc1127596017@nixpkgs.nixlore.dev>
In-Reply-To: <219906.rc1127247895@nixpkgs.nixlore.dev>
References: <219906@nixpkgs.nixlore.dev> <219906.rc1127247895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219906#discussion_r1127596017
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/woodpecker/agent.nix b/nixos/modules/services/continuous-integration/woodpecker/agent.nix
> @@ -0,0 +1,78 @@
> [...]
> +        after = [ "network-online.target" ];
> +        wants = [ "network-online.target" ];
> +        serviceConfig = {
> +          User = cfg.user;
> +          WorkingDirectory = cfg.stateDir;
> +          ExecStart = "${pkgs.woodpecker-agent}/bin/woodpecker-agent";
> +          Restart = "on-failure";
> +          RestartSec = 120;

Because I copied the default, will change it to 15 sec, should be long enough.
