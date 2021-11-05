From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/google-compute-config: fix module
Date: Fri, 05 Nov 2021 19:53:15 +0000
Message-ID: <144761.rc743938974@nixpkgs.nixlore.dev>
In-Reply-To: <144761.rc743834424@nixpkgs.nixlore.dev>
References: <144761@nixpkgs.nixlore.dev> <144761.rc743834424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144761#discussion_r743938974
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/google-compute-guest-agent/default.nix b/pkgs/tools/virtualization/google-compute-guest-agent/default.nix
> @@ -0,0 +1,37 @@
> +{ lib, fetchFromGitHub, buildGoModule, makeWrapper, google-compute-guest-configs }:
> +
> +let
> +  version = "20211019.00";
> +
> +in buildGoModule {
> +  inherit version;
> +  pname = "guest-agent";

For that reason I added rec. This is the default recommended style which should be used in most cases and I don't see any reason to not use it in this package.
