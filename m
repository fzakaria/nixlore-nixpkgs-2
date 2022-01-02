From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentoonz: 1.4.0 -> 1.5.0
Date: Sun, 02 Jan 2022 18:48:23 +0000
Message-ID: <151500.rc777242415@nixpkgs.nixlore.dev>
In-Reply-To: <151500.patch.a20e31bf09da@nixpkgs.nixlore.dev>
References: <151500@nixpkgs.nixlore.dev> <151500.patch.a20e31bf09da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151500#discussion_r777242415
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27591,9 +27591,11 @@ with pkgs;
>  
>    opentimestamps-client = python3Packages.callPackage ../tools/misc/opentimestamps-client {};
>  
> -  opentoonz = (qt514.overrideScope' (_: _: {
> -    libtiff = callPackage ../applications/graphics/opentoonz/libtiff.nix { };
> -  })).callPackage ../applications/graphics/opentoonz { };
> +  opentoonz-libtiff = callPackage ../applications/graphics/opentoonz/libtiff.nix { };
> +  opentoonz = qt5.callPackage ../applications/graphics/opentoonz {

```suggestion
  opentoonz = let
    opentoonz-libtiff = callPackage ../applications/graphics/opentoonz/libtiff.nix { };
  in qt5.callPackage ../applications/graphics/opentoonz {
```
