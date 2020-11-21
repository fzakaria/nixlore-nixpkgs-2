From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add freeciv service
Date: Sat, 21 Nov 2020 17:02:28 +0000
Message-ID: <104460.rc528218316@nixpkgs.nixlore.dev>
In-Reply-To: <104460.rc528203893@nixpkgs.nixlore.dev>
References: <104460@nixpkgs.nixlore.dev> <104460.rc528203893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104460#discussion_r528218316
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/freeciv.nix b/nixos/modules/services/games/freeciv.nix
> @@ -0,0 +1,190 @@
> [...]
> +      description = "Freeciv Service";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      environment.HOME = "/var/lib/freeciv";
> +      serviceConfig = {
> +        Restart = "on-failure";
> +        RestartSec = "5s";
> +        #StandardInput = "fd:freeciv.socket";

Ok, I was able to reproduce the error by manually removing `/run/freeciv.stdin` and then restarting the `freeciv.service`. Restarting `freeciv.socket` fixed it. If this is the only path to trigger this error this should not be a concern.
