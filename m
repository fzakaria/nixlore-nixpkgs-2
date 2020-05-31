From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nixpkgs support for `dhall-to-nixpkgs`
Date: Sun, 31 May 2020 21:58:40 +0000
Message-ID: <89237.rc432988383@nixpkgs.nixlore.dev>
In-Reply-To: <89237.patch.dcce6caa80db@nixpkgs.nixlore.dev>
References: <89237@nixpkgs.nixlore.dev> <89237.patch.dcce6caa80db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89237#discussion_r432988383
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/dhall-packages.nix b/pkgs/top-level/dhall-packages.nix
> @@ -8,20 +8,40 @@ let
> [...]
> +            }
> +          );
> +
>        buildDhallPackage =
>          callPackage ../development/interpreters/dhall/build-dhall-package.nix { };
>  
> +      buildDhallGitHubPackage =
> +        callPackage ../development/interpreters/dhall/build-dhall-github-package.nix { };

Does it make sense to specialize this to github in nixpkgs? The dhall builder can just assume that `pkgs.fetchFromGitHub` exists (it’s a stable interface of nixpkgs) and then put the result into `src`, which makes it easily extendable to other source locations.
