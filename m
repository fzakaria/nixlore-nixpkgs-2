From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnuradioPackages.osmosdr: enable for gnuradio 3.10
Date: Sat, 15 Apr 2023 16:09:40 +0000
Message-ID: <226300.rc1167574315@nixpkgs.nixlore.dev>
In-Reply-To: <226300.rc1167572180@nixpkgs.nixlore.dev>
References: <226300@nixpkgs.nixlore.dev> <226300.rc1167572180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226300#discussion_r1167574315
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/gnuradio-modules/osmosdr/default.nix b/pkgs/development/gnuradio-modules/osmosdr/default.nix
> @@ -27,24 +29,30 @@ let
>    version = {
>      "3.7" = "0.1.5";
>      "3.8" = "0.2.3";

> After doing that (and updating the hash on a line below), the build failed:
> 
> ```
> $ nix-build -A gnuradio3_8Packages.osmosdr
> [...]
> CMake Error at CMakeLists.txt:45 (find_package):
>   Could not find a configuration file for package "Gnuradio" that is
>   compatible with requested version "3.9".
> 
>   The following configuration files were considered but not accepted:
> 
>     /nix/store/h8aic81cmz7mzfdwzp3xkrrcg2a99fcg-gnuradio-3.8.5.0/lib/cmake/gnuradio/GnuradioConfig.cmake, version: 3.8.5.0
> 
> 
> 
> -- Configuring incomplete, errors occurred!
> See also "/build/gr-osmosdr/build/CMakeFiles/CMakeOutput.log".
> error: build of '/nix/store/r9md502855k6j39lj4314qfhh246fg2i-gr-osmosdr-0.2.4.drv' failed [...]
> ```
> 
> Btw, you linked to [this](https://gitea.osmocom.org/sdr/gr-osmosdr/src/commit/82d6b6db78c829ddf7511826bd2b64be2bc189d5/CMakeLists.txt#L23), which is the minimum _cmake_ version, not gnuradio :-)

I am sorry, I am absolutely blind :smile:
