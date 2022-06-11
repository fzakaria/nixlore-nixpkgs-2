From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/58] Fix packages broken by gcc 10->11 update
Date: Sat, 11 Jun 2022 13:14:49 +0000
Message-ID: <175177.rc895025409@nixpkgs.nixlore.dev>
In-Reply-To: <175177.patch.8a6dbc8b7d4e@nixpkgs.nixlore.dev>
References: <175177@nixpkgs.nixlore.dev> <175177.patch.8a6dbc8b7d4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175177#discussion_r895025409
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6732,9 +6732,8 @@ with pkgs;
>  
>    gsmartcontrol = callPackage ../tools/misc/gsmartcontrol { };
>  
> -  gsmlib = callPackage ../development/libraries/gsmlib {
> -    autoreconfHook = buildPackages.autoreconfHook269;
> -  };
> +  gsmlib = callPackage ../development/libraries/gsmlib
> +    { stdenv = gcc10StdenvCompat; autoreconfHook = buildPackages.autoreconfHook269; };

```suggestion
  gsmlib = callPackage ../development/libraries/gsmlib {
    stdenv = gcc10StdenvCompat;
    autoreconfHook = buildPackages.autoreconfHook269;
  };
```
