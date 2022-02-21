From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Flutter fixup
Date: Mon, 21 Feb 2022 02:46:17 +0000
Message-ID: <160942.rc810742465@nixpkgs.nixlore.dev>
In-Reply-To: <160942.rc810654035@nixpkgs.nixlore.dev>
References: <160942@nixpkgs.nixlore.dev> <160942.rc810654035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160942#discussion_r810742465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
> @@ -223,20 +227,25 @@ let
> [...]
>      flutter build linux --release -v
> +  '';
>  
> +  buildPhase = ''
> +    runHook preBuild
> +    runHook flutterBuildPhase
>      runHook postBuild
>    '';

If you want to run something before you would put it into preBuild and for after into postBuild. Basically this would already achieve this:

```suggestion
  preConfigurePhases = [ "flutterConfigurePhase" ];

  # avoid cmake phase
  configurePhase = "true";

  buildPhase = ''
    runHook preBuild

    # for some reason fluffychat build breaks without this - seems file gets overriden by some tool
    mv pubspec-backup pubspec.yaml
    mkdir -p build/flutter_assets/fonts

    flutter packages get --offline -v
    flutter build linux --release -v

    runHook postBuild
  '';
```
