From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dockerTools: add streaming image support, improve speed and reduce IO
Date: Fri, 19 Jun 2020 08:49:20 +0000
Message-ID: <91084.rc442715215@nixpkgs.nixlore.dev>
In-Reply-To: <91084.patch.4bff5b7f3d2b@nixpkgs.nixlore.dev>
References: <91084@nixpkgs.nixlore.dev> <91084.patch.4bff5b7f3d2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91084#discussion_r442715215
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -904,4 +684,117 @@ rec {
> [...]
> +         inherit config;
> +         architecture = buildPackages.go.GOARCH;
> +         os = "linux";
> +      });
> +      customisationLayer = runCommand "${name}-customisation-layer" { inherit extraCommands; } ''
> +        cp -r ${contentsEnv}/ $out
> +
> +        if [[ -n $extraCommands ]]; then

```suggestion
        if [[ -n "$extraCommands" ]]; then
```
