From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: android: Fix prebuilt toolchain
Date: Sat, 20 Mar 2021 23:37:45 +0000
Message-ID: <113122.rc598189393@nixpkgs.nixlore.dev>
In-Reply-To: <113122.patch.a5d373dee7be@nixpkgs.nixlore.dev>
References: <113122@nixpkgs.nixlore.dev> <113122.patch.a5d373dee7be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113122#discussion_r598189393
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
> @@ -48,35 +48,52 @@ let
> [...]
> -    # shitty googly wrappers
> -    rm -f $out/bin/${stdenv.targetPlatform.config}-gcc $out/bin/${stdenv.targetPlatform.config}-g++
> -  '';
> +      
> +
> +      patchShebangs $out/bin
> +
> +    '';

```suggestion
      patchShebangs $out/bin
    '';
```
