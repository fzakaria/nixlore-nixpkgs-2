From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt-5/modules/qtbase.nix: add configureFlags for cross
Date: Sat, 18 Mar 2023 15:52:12 +0000
Message-ID: <220313.rc1141040023@nixpkgs.nixlore.dev>
In-Reply-To: <220313.patch.9df57edac436@nixpkgs.nixlore.dev>
References: <220313@nixpkgs.nixlore.dev> <220313.patch.9df57edac436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220313#discussion_r1141040023
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -29,6 +29,9 @@
>  
>  let
>    debugSymbols = debug || developerBuild;
> +  qtPlatform = plat: with plat;
> +    if isAarch64 && isLinux then "linux-arm-generic-g++"
> +    else throw "please add a qtPlatform entry for ${plat.config}";

```suggestion
    else throw "Please add a qtPlatformCross entry for ${plat.config}";
```
where can we find the special cross string?
