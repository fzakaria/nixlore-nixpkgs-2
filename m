From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Tue, 16 Feb 2021 20:03:18 +0000
Message-ID: <113244.rc577101225@nixpkgs.nixlore.dev>
In-Reply-To: <113244.rc577070405@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.rc577070405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r577101225
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/builds.nix b/nixos/modules/services/misc/sourcehut/builds.nix
> @@ -0,0 +1,166 @@
> [...]
> +            Group = "nginx";
> +            Restart = "always";
> +          };
> +          serviceConfig.ExecStart = "${pkgs.sourcehut.buildsrht}/bin/builds.sr.ht-worker";
> +
> +          # TODO: properly create and register build images and have a configuration to add more
> +          preStart = let
> +              pkgs_unstable= builtins.fetchGit {

Should we pin some to 20.09 and 20.03? And one to the nixos-unstable (or just one that is the inherited nixpkgs under evaluation?)

This should also be exposed via an option setting of some kind rather than hardcoded in this fashion.
