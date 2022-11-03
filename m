From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: add aarch64-darwin support
Date: Thu, 03 Nov 2022 18:45:17 +0000
Message-ID: <196133.rc1013282331@nixpkgs.nixlore.dev>
In-Reply-To: <196133.patch.cd09fd59c704@nixpkgs.nixlore.dev>
References: <196133@nixpkgs.nixlore.dev> <196133.patch.cd09fd59c704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196133#discussion_r1013282331
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
> @@ -151,12 +157,18 @@ let
> [...]
> -  startScript = ''
> +  startScript = (if stdenv.hostPlatform.isLinux then ''
>      #!${bash}/bin/bash
>      export PUB_CACHE=''${PUB_CACHE:-"$HOME/.pub-cache"}
>      export ANDROID_EMULATOR_USE_SYSTEM_LIBS=1
>      ${fhsEnv}/bin/${drvName}-fhs-env ${flutter}/bin/flutter --no-version-check "$@"
> -  '';
> +  '' else ''

```suggestion
  ''
  + lib.optionalString stdenv.hostPlatform.isDarwin ''
```
