From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] temporal-cli: fix missing meta.platforms preventing Hydra builds
Date: Sun, 23 Jul 2023 21:03:54 +0000
Message-ID: <243518.rc1271557739@nixpkgs.nixlore.dev>
In-Reply-To: <243518.patch.e02835447996@nixpkgs.nixlore.dev>
References: <243518@nixpkgs.nixlore.dev> <243518.patch.e02835447996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243518#discussion_r1271557739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/temporal-cli/default.nix b/pkgs/applications/networking/cluster/temporal-cli/default.nix
> @@ -1,6 +1,15 @@
> -{ lib, fetchFromGitHub, buildGoModule, installShellFiles, symlinkJoin }:
> +{ lib, fetchFromGitHub, buildGoModule, go, installShellFiles, symlinkJoin }:
>  
>  let
> +  meta = with lib; {
> +    description = "Temporal CLI";

That is rather short
