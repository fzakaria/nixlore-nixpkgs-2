From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add store dependencies of the customization layer
Date: Thu, 02 Dec 2021 22:28:18 +0000
Message-ID: <148341.rc761513573@nixpkgs.nixlore.dev>
In-Reply-To: <148341.patch.48cfdc8ca57b@nixpkgs.nixlore.dev>
References: <148341@nixpkgs.nixlore.dev> <148341.patch.48cfdc8ca57b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148341#discussion_r761513573
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -864,13 +864,13 @@ rec {
> [...]
> +          [ baseJson customisationLayer ]
>          );
>          overallClosure = writeText "closure" (lib.concatStringsSep " " closureRoots);
>  
>          # These derivations are only created as implementation details of docker-tools,
>          # so they'll be excluded from the created images.
> -        unnecessaryDrvs = [ baseJson overallClosure ];
> +        unnecessaryDrvs = [ baseJson overallClosure customisationLayer ];

The customization layer itself should not be copied to the store. It is highly unlikely to be self-referential via its store path, so we always remove it from the store. Its dependencies _are_ added because these removals are shallow.
