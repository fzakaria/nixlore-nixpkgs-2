From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: start deprecating non-list cmakeFlags
Date: Tue, 05 Jul 2022 12:52:12 +0000
Message-ID: <180067.rc913761966@nixpkgs.nixlore.dev>
In-Reply-To: <180067.rc913660248@nixpkgs.nixlore.dev>
References: <180067@nixpkgs.nixlore.dev> <180067.rc913660248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180067#discussion_r913761966
X-GitHub-Login: Artturin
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

https://github.com/NixOS/nixpkgs/pull/78613#discussion_r912571372
