From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hackrf: 2018.01.1 -> 2021.03.1
Date: Sun, 10 Oct 2021 17:40:57 +0000
Message-ID: <141141.rc725672939@nixpkgs.nixlore.dev>
In-Reply-To: <141141.patch.acb7f9b0ce4f@nixpkgs.nixlore.dev>
References: <141141@nixpkgs.nixlore.dev> <141141.patch.acb7f9b0ce4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141141#discussion_r725672939
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/hackrf/default.nix b/pkgs/applications/radio/hackrf/default.nix
> @@ -25,6 +25,7 @@ stdenv.mkDerivation rec {
>  
>    preConfigure = ''
>      cd host
> +    sed -i 's/find_library (FFTW_LIBRARIES NAMES fftw3)/find_library (FFTW_LIBRARIES NAMES fftw3f)/' cmake/modules/FindFFTW.cmake

Usually this kind of patching is done in postPatch and either via a patch or with substituteInPlace.
