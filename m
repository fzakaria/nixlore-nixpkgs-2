From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/58] Fix packages broken by gcc 10->11 update
Date: Sat, 11 Jun 2022 13:13:44 +0000
Message-ID: <175177.rc895025329@nixpkgs.nixlore.dev>
In-Reply-To: <175177.patch.8a6dbc8b7d4e@nixpkgs.nixlore.dev>
References: <175177@nixpkgs.nixlore.dev> <175177.patch.8a6dbc8b7d4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175177#discussion_r895025329
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32284,12 +32269,8 @@ with pkgs;
> [...]
> -  stuntrally = callPackage ../games/stuntrally {
> -    ogre = ogre1_9;
> -    mygui = mygui.override {
> -      withOgre = true;
> -    };
> -  };
> +  stuntrally = callPackage ../games/stuntrally
> +    { stdenv = gcc10StdenvCompat; ogre = ogre1_9; mygui = mygui.override { withOgre = true; }; };

This formatting is very odd.

```suggestion
;
  stuntrally = callPackage ../games/stuntrally {
    stdenv = gcc10StdenvCompat;
    ogre = ogre1_9;
    mygui = mygui.override { withOgre = true; };
  };
```
