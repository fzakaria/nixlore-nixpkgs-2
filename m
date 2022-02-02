From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckstation: 0.pre+date=2021-12-16 -> 0.pre+date=2022-01-18
Date: Wed, 02 Feb 2022 20:29:16 +0000
Message-ID: <157838.rc797987216@nixpkgs.nixlore.dev>
In-Reply-To: <157838.patch.c559795c0fd8@nixpkgs.nixlore.dev>
References: <157838@nixpkgs.nixlore.dev> <157838.patch.c559795c0fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157838#discussion_r797987216
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/duckstation/default.nix b/pkgs/misc/emulators/duckstation/default.nix
> @@ -53,6 +53,7 @@ mkDerivation rec {
>    ];
>  
>    cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"

You should set `cmakeBuildType` instead if you want to set this, the CMake setup hook will use it accordingly & it's easier to override. As you can see though, it already defaults to `Release` so this isn't needed.

https://github.com/NixOS/nixpkgs/blob/c7c159af4d542580fd62c98a61eb0efd885dce74/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L107

```suggestion
```
