From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio.pkgs: init + 3.8 -> 3.9
Date: Thu, 25 Feb 2021 21:20:37 +0000
Message-ID: <106599.c786228681@nixpkgs.nixlore.dev>
In-Reply-To: <106599@nixpkgs.nixlore.dev>
References: <106599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106599#issuecomment-786228681
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding failing builds:

* gnuradio 3.7 seems to be incompatible with UHD 4.0
* gnuradio 3.8 minimal fails because you forgot the following part of the patch:



> ```diff
> @@ -56,11 +57,13 @@ let
>          pkg-config
>          orc
>        ];
> +      # when gr-qtgui is disabled, icu needs to be included, otherwise
> +      # building with boost 1.7x fails
>        runtime = [
>          boost
>          log4cpp
>          mpir
> -      ];
> +      ] ++ lib.optionals (!(hasFeature "gr-qtgui" features)) [ icu ];
>        pythonNative = with python.pkgs; [
>          Mako
>          six
> ```
