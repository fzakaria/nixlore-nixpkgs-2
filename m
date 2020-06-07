From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.geant4: init at 10.6.2
Date: Sun, 07 Jun 2020 08:10:02 +0000
Message-ID: <89688.rc436337470@nixpkgs.nixlore.dev>
In-Reply-To: <89688.patch.6fa6decdedfd@nixpkgs.nixlore.dev>
References: <89688@nixpkgs.nixlore.dev> <89688.patch.6fa6decdedfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89688#discussion_r436337470
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/geant4/default.nix b/pkgs/development/libraries/physics/geant4/default.nix
> @@ -52,11 +71,14 @@ stdenv.mkDerivation rec {
> [...]
> +    "-DGEANT4_USE_PYTHON=${if enablePython then "ON" else "OFF"}"
>      "-DGEANT4_USE_RAYTRACER_X11=${if enableRaytracerX11 then "ON" else "OFF"}"
>      "-DGEANT4_USE_SYSTEM_CLHEP=${if clhep != null then "ON" else "OFF"}"
>      "-DGEANT4_USE_SYSTEM_EXPAT=${if expat != null then "ON" else "OFF"}"
>      "-DGEANT4_USE_SYSTEM_ZLIB=${if zlib != null then "ON" else "OFF"}"
>      "-DGEANT4_BUILD_MULTITHREADED=${if enableMultiThreading then "ON" else "OFF"}"
> +  ] ++ stdenv.lib.optionals (enableMultiThreading && enablePython) [
> +    "-DGEANT4_BUILD_TLS_MODEL=global-dynamic"

Can you add a comment explaining why this is required?  Does the thread local storage just not work unless it's flagged as global-dynamic?  This also isn't in the original file.
