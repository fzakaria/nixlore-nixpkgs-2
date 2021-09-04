From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symlinkJoin: use mkDerivation instead of runCommand
Date: Sat, 04 Sep 2021 19:45:46 +0000
Message-ID: <136597.rc702321411@nixpkgs.nixlore.dev>
In-Reply-To: <136597.patch.dcfd5b5523ff@nixpkgs.nixlore.dev>
References: <136597@nixpkgs.nixlore.dev> <136597.patch.dcfd5b5523ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136597#discussion_r702321411
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -313,27 +313,27 @@ rec {
> [...]
> -        done
> -        ${postBuild}
> -      '';
> +      defaultAttr = {
> +        inherit preferLocalBuild allowSubstitutes;
> +        dontUnpack = true;
> +        passAsFile = [ "paths" ];
> +        installPhase = ''

This should keep semantics as similar to before as possible, specifically we want to avoid that specifying ordinary phases can work (this would be quite confusing, since `postBuild` is executed in `installPhase` here for example), also running things like `fixupPhase` and `configurePhase` as well as `buildPhase` which then no op is unnecessary.

```suggestion
        passAsFile = [ "paths" ];
        buildCommand = ''
```
