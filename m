From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add bootstrap tools for aarch64-darwin and add to supportedSystems
Date: Tue, 18 May 2021 18:13:16 +0000
Message-ID: <123557.c843414942@nixpkgs.nixlore.dev>
In-Reply-To: <123557@nixpkgs.nixlore.dev>
References: <123557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123557#issuecomment-843414942
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This change is not required?
> 
> ```diff
> --- a/pkgs/top-level/release.nix
> +++ b/pkgs/top-level/release.nix
> @@ -180,7 +180,7 @@ let
>            # Cross compiled bootstrap tools
>            aarch64-darwin =
>              let
> -              bootstrap = import ../stdenv/darwin/make-bootstrap-tools.nix { system = "x86_64-darwin"; crossSystem = "aarch64-darwin"; };
> +              bootstrap = import ../stdenv/darwin/make-bootstrap-tools.nix { system = "aarch64-darwin"; };
>              in {
>                # Distribution only for now
>                inherit (bootstrap) dist;
> ```

The bootstrap tools can be built either cross or native. Currently the cross compiled tools have had more testing, so I’m inclined to keep them for now. I’ve also seen reports that natively rebuilt tools behave slightly differently (shows up as a dylib not found error when building expat), so until I’ve investigated that I think we’re best to stick with the tools that we know to work.
