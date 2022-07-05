From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: start deprecating non-list cmakeFlags
Date: Tue, 05 Jul 2022 12:45:01 +0000
Message-ID: <180067.rc913754958@nixpkgs.nixlore.dev>
In-Reply-To: <180067.rc913660248@nixpkgs.nixlore.dev>
References: <180067@nixpkgs.nixlore.dev> <180067.rc913660248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180067#discussion_r913754958
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/faust/faust2.nix b/pkgs/applications/audio/faust/faust2.nix
> @@ -58,9 +58,10 @@ let
> [...]
>  
> -    cmakeFlags = ''
> -      -C ../backends/all.cmake -C  ../targets/all.cmake ..
> -    '';
> +    cmakeFlags = [
> +      "-C../backends/all.cmake"
> +      "-C../targets/all.cmake"
> +    ];

That should already be passed by CMake setup hook. **Edit:** Behaviour with two source paths is not even defined AFAICT: https://cmake.org/cmake/help/latest/manual/cmake.1.html#generate-a-project-buildsystem

**Edit2:** Comparing outputs, they are equivalent.
