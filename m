From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add bootstrap tools for aarch64-darwin and add to supportedSystems
Date: Tue, 18 May 2021 18:13:44 +0000
Message-ID: <123557.c843415264@nixpkgs.nixlore.dev>
In-Reply-To: <123557@nixpkgs.nixlore.dev>
References: <123557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123557#issuecomment-843415264
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This change is not required? (saw it somewhere on the IRC)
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

Maybe we should leave the cross bootstrap job for now and add a native boostrap job as well? At least until we are happy?
