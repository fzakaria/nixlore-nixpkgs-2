From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: v1.22.3+k3s1 -> 1.23.3+k3s1
Date: Fri, 04 Feb 2022 08:45:41 +0000
Message-ID: <158089.rc799264815@nixpkgs.nixlore.dev>
In-Reply-To: <158089.patch.02f8cd56dcd9@nixpkgs.nixlore.dev>
References: <158089@nixpkgs.nixlore.dev> <158089.patch.02f8cd56dcd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158089#discussion_r799264815
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
> @@ -260,27 +220,79 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  unpackPhase = "true";
> +  # Override the module build phase specifically to skip 'runHook preBuild'
> +  # Why? Because in the 'preBuild' phase for the package, we run 'go generate'.
> +  # The 'go generate' code runs 'go run ./pkg/...' stuff.
> +  # That go generate code thus depends on having a module directory to go run
> +  # stuff... so we can't run the go generate before the module vendoring step.
> +  # But the go-module part of buildGoModule does just that, it runs our

This might be something to start a separate discussion about.
It feels like there should be a way to, perhaps, set `modPreBuildPhase` to prevent the default `modBuildPhase` from using `preBuildPhase`.
