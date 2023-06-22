From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flite: add audiobackend option
Date: Thu, 22 Jun 2023 13:32:12 +0000
Message-ID: <239194.rc1238536367@nixpkgs.nixlore.dev>
In-Reply-To: <239194.patch.9a982a694624@nixpkgs.nixlore.dev>
References: <239194@nixpkgs.nixlore.dev> <239194.patch.9a982a694624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239194#discussion_r1238536367
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flite/default.nix b/pkgs/development/libraries/flite/default.nix
> @@ -11,7 +13,10 @@ stdenv.mkDerivation rec {
>      sha256 = "1n0p81jzndzc1rzgm66kw9ls189ricy5v1ps11y0p2fk1p56kbjf";
>    };
>  
> -  buildInputs = lib.optionals stdenv.isLinux [ alsa-lib ];
> +  buildInputs = let
> +    audio = lib.optionals (audioBackend == "alsa") [ alsa-lib ]
> +    ++ lib.optionals (audioBackend == "pulseaudio") [ libpulseaudio ];
> +  in lib.optionals stdenv.isLinux audio;

```suggestion
  buildInputs = lib.optional (stdenv.isLinux && audioBackend == "alsa") alsa-lib
    ++ lib.optional (stdenv.isLinux && audioBackend == "pulseaudio") libpulseaudio;
```
