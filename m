From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: v1.22.3+k3s1 -> 1.23.3+k3s1
Date: Sat, 05 Feb 2022 05:41:49 +0000
Message-ID: <158089.rc799992290@nixpkgs.nixlore.dev>
In-Reply-To: <158089.rc799264815@nixpkgs.nixlore.dev>
References: <158089@nixpkgs.nixlore.dev> <158089.rc799264815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158089#discussion_r799992290
X-GitHub-Login: zowoq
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

Could all of it be done in an overridden `buildPhase`?

Would mean needing to run `go build` and set `ldflags` and so forth but that may be simpler than trying to work around the prebuild/vendor problem?
