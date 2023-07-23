From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] temporal-cli: fix missing meta.platforms preventing Hydra builds
Date: Sun, 23 Jul 2023 22:26:44 +0000
Message-ID: <243518.rc1271568368@nixpkgs.nixlore.dev>
In-Reply-To: <243518.rc1271557739@nixpkgs.nixlore.dev>
References: <243518@nixpkgs.nixlore.dev> <243518.rc1271557739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243518#discussion_r1271568368
X-GitHub-Login: amarshall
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

Sure, I’m just copying what was already here, I can improve it though.
