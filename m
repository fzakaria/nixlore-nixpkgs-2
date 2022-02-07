From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: v1.22.3+k3s1 -> 1.23.3+k3s1
Date: Mon, 07 Feb 2022 07:18:12 +0000
Message-ID: <158089.rc800368983@nixpkgs.nixlore.dev>
In-Reply-To: <158089.rc799264815@nixpkgs.nixlore.dev>
References: <158089@nixpkgs.nixlore.dev> <158089.rc799264815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158089#discussion_r800368983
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

I moved it all into a build phase, and I think it's a little better that way!

I'm still stuck with `proxyVendor`, or else the `go generate` step is unable to correctly find build dependencies for its internal `go run`... but overall, that doesn't seem like a big deal.
