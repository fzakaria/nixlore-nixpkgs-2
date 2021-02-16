From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] go: default to 1.16, use binary bootstrap for all platforms
Date: Tue, 16 Feb 2021 01:23:06 +0000
Message-ID: <113230.rc576495145@nixpkgs.nixlore.dev>
In-Reply-To: <113230.rc576483328@nixpkgs.nixlore.dev>
References: <113230@nixpkgs.nixlore.dev> <113230.rc576483328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113230#discussion_r576495145
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.15.nix b/pkgs/development/compilers/go/1.15.nix
> @@ -11,9 +11,9 @@ let
> [...]
>    inherit (lib) optionals optionalString;
>  
> -  go_bootstrap = callPackage ./bootstrap.nix {
> -    inherit Security;
> -  };
> +  version = "1.15.8";
> +
> +  go_bootstrap = callPackage ./bootstrap.nix { };

> Another reason to keep separate bootstraps for now: just updating the bootstrap to add `go_1_16` (without changing the default go version) will cause a rebuild of all go packages.

I'm not sure why we need to update bootstrap to add `go_1_16` until go1.16 is the default.

The timeline I have in mind:

1. Merge this, rebuilding all Go packages.
2. Merge #107937, building packages for Go 1.16 (bootstrapped from Go 1.13).
3. Merge a PR that changes both bootstrap and default Go versions to 1.16, rebuilding all packages.

I don't really see any convenient scenarios with fewer than two full rebuilds between current situation and Go 1.16 being the default with this PR merged.
