From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildDartPackage: init, dart-sass: init at 1.26.10
Date: Thu, 22 Apr 2021 19:45:44 +0000
Message-ID: <92814.rc618691713@nixpkgs.nixlore.dev>
In-Reply-To: <92814.patch.d55ff34bab8c@nixpkgs.nixlore.dev>
References: <92814@nixpkgs.nixlore.dev> <92814.patch.d55ff34bab8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92814#discussion_r618691713
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/default.nix b/pkgs/build-support/dart/default.nix
> @@ -0,0 +1,165 @@
> [...]
> +  dartOpts = with stdenv.lib;
> +    concatStringsSep " " ((optional (buildType == "debug") "--enable-asserts")
> +      ++ [ "-Dversion=${version}" ] ++ dartFlags);
> +
> +  buildSnapshots = let
> +    inherit (stdenv.lib) concatStringsSep mapAttrsToList;
> +    buildSnapshot = name: path:
> +      with stdenv.lib; ''

```suggestion
    inherit (lib) concatStringsSep mapAttrsToList;
    buildSnapshot = name: path:
      with lib; ''
```
