From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.3.8 -> 22.0.1
Date: Thu, 24 Feb 2022 18:18:10 +0000
Message-ID: <161085.rc814146665@nixpkgs.nixlore.dev>
In-Reply-To: <161085.patch.c8eda85fb642@nixpkgs.nixlore.dev>
References: <161085@nixpkgs.nixlore.dev> <161085.patch.c8eda85fb642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161085#discussion_r814146665
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -118,11 +112,9 @@ self = stdenv.mkDerivation {
>      "-Ddri-search-path=${libglvnd.driverLink}/lib/dri"
>  
>      "-Dplatforms=${concatStringsSep "," eglPlatforms}"
> -    "-Ddri-drivers=${concatStringsSep "," driDrivers}"
>      "-Dgallium-drivers=${concatStringsSep "," galliumDrivers}"
>      "-Dvulkan-drivers=${concatStringsSep "," vulkanDrivers}"
>  
> -    "-Ddri-drivers-path=${placeholder "drivers"}/lib/dri"

Leaving this in seems to avoid the reference cycle.
