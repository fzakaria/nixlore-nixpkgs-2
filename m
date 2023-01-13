From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ffmpeg: merge ffmpeg and ffmpeg-full
Date: Fri, 13 Jan 2023 20:06:44 +0000
Message-ID: <204198.rc1069973245@nixpkgs.nixlore.dev>
In-Reply-To: <204198@nixpkgs.nixlore.dev>
References: <204198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204198#discussion_r1069973245
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dav1d/default.nix b/pkgs/development/libraries/dav1d/default.nix
> @@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
>      "-Denable_examples=${lib.boolToString withExamples}"
>    ];
>  
> -  doCheck = true;
> +  doCheck = stdenv.hostPlatform == stdenv.buildPlatform;

in `buildPythonPackage` we could also convert `true` to `stdenv.hostPlatform == stdenv.buildPlatform;`. I highly doubt we're going to see the use of an emulator in the `checkPhase` anytime soon.
