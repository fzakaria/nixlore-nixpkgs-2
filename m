From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] woodpecker-{agent,cli,server}: init at 0.15.3
Date: Fri, 24 Jun 2022 10:13:12 +0000
Message-ID: <178441.rc905925319@nixpkgs.nixlore.dev>
In-Reply-To: <178441.patch.bc7c0c919d35@nixpkgs.nixlore.dev>
References: <178441@nixpkgs.nixlore.dev> <178441.patch.bc7c0c919d35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178441#discussion_r905925319
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/woodpecker/frontend.nix b/pkgs/development/tools/continuous-integration/woodpecker/frontend.nix
> @@ -0,0 +1,45 @@
> +{ lib, fetchFromGitHub, fetchYarnDeps, mkYarnPackage }:
> +let
> +  inherit (import ./common.nix { inherit lib fetchFromGitHub; })

If we assign this to a variable and inherit from it we don't need to maintain two lists to inherit things.
