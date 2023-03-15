From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Octave packages: auto update script and fixes
Date: Wed, 15 Mar 2023 13:18:38 +0000
Message-ID: <207359.rc1137053354@nixpkgs.nixlore.dev>
In-Reply-To: <207359.rc1059642011@nixpkgs.nixlore.dev>
References: <207359@nixpkgs.nixlore.dev> <207359.rc1059642011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207359#discussion_r1137053354
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/build-octave-package.nix b/pkgs/development/interpreters/octave/build-octave-package.nix
> @@ -62,13 +62,18 @@ let
>    ]
>    ++ nativeBuildInputs;
>  
> +  passthru' = {
> +    updateScript = ../../../../maintainers/scripts/update-octave-packages;

> > Does the script automatically gets the `default.nix` of the expression's path?
> I think so? `update-octave-packages` is a `#!/usr/bin/env nix-shell` script that calls out to the `update-octave-shell.nix` environment. I am not sure the best way to get the script to be picked up.

I'm afraid there is a problem with this passthru... `updateScript` doesn't get the package's `default.nix` as argument with this:

```sh
nix-shell maintainers/scripts/update.nix --argstr package octavePackages.statistics --argstr commit true
```

Fails.
