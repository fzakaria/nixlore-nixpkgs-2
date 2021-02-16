From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Tue, 16 Feb 2021 19:10:33 +0000
Message-ID: <113244.rc577070405@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.ab2c09a8a20b@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.ab2c09a8a20b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r577070405
X-GitHub-Login: cole-h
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

-1 on this. Definitely not a fan of having to clone yet another Nixpkgs instance, especially since it's so heavy-weight these days.
