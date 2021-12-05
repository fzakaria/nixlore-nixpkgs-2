From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] bespokesynth: 1.0 -> 1.1.0. Fixing issues with file loading
Date: Sun, 05 Dec 2021 21:32:39 +0000
Message-ID: <144708.rc762618300@nixpkgs.nixlore.dev>
In-Reply-To: <144708.patch.4ceb6608439a@nixpkgs.nixlore.dev>
References: <144708@nixpkgs.nixlore.dev> <144708.patch.4ceb6608439a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144708#discussion_r762618300
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bespokesynth/default.nix b/pkgs/applications/audio/bespokesynth/default.nix
> @@ -50,70 +28,69 @@ let
> [...]
> +    sha256 = "sha256-PN0Q6/gI1PeMaF/8EZFGJdLR8JVHQZfWunAhOIQxkHw=";
> +    fetchSubmodules = true;
>    };
>  
> -  configurePhase = ''
> -    runHook preConfigure
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=${buildType}"

[This is already handled by `cmakeBuildType`, defaulting to `Release` by default.](https://github.com/NixOS/nixpkgs/blob/a0dbe47318bbab7559ffbfa7c4872a517833409f/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L107) EDIT: Though you might have to set that explicitly for the Darwin fix to work.
