From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] craftos-pc: init plugins compatibility
Date: Mon, 30 Jan 2023 10:28:59 +0000
Message-ID: <213486.rc1090436973@nixpkgs.nixlore.dev>
In-Reply-To: <213486.patch.124084b8e924@nixpkgs.nixlore.dev>
References: <213486@nixpkgs.nixlore.dev> <213486.patch.124084b8e924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213486#discussion_r1090436973
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2020,13 +2020,11 @@ with pkgs;
> [...]
> -  darcnes = callPackage ../applications/emulators/darcnes { };
> -
> -  desmume = callPackage ../applications/emulators/desmume { };
> -
> -  dgen-sdl = callPackage ../applications/emulators/dgen-sdl { };
> +  # Wraps without trigerring a rebuild
> +  wrapCraftosPC = callPackage ../applications/emulators/craftos-pc/wrapper.nix { };
> +  craftos-pc = wrapCraftosPC craftos-pc-unwrapped { };

```suggestion
  craftos-pc = (callPackage ../applications/emulators/craftos-pc/wrapper.nix { })craftos-pc-unwrapped { };
```
or do we need the wrapper in top-level?
