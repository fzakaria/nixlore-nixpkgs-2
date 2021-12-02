From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add store dependencies of the customization layer
Date: Thu, 02 Dec 2021 22:00:14 +0000
Message-ID: <148341.rc761497862@nixpkgs.nixlore.dev>
In-Reply-To: <148341.patch.48cfdc8ca57b@nixpkgs.nixlore.dev>
References: <148341@nixpkgs.nixlore.dev> <148341.patch.48cfdc8ca57b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148341#discussion_r761497862
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -864,13 +864,13 @@ rec {
>          };
>  
>          closureRoots = lib.optionals includeStorePaths /* normally true */ (
> -          [ baseJson ] ++ contentsList
> +          [ baseJson customisationLayer ]

`customizationLayer` includes the `contentsList`, so the closure of `closureRoots` is only extended with this line change.
