From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildFlutterApplication: Wrap buildDartApplication
Date: Tue, 29 Aug 2023 02:37:16 +0000
Message-ID: <231483.rc1308132035@nixpkgs.nixlore.dev>
In-Reply-To: <231483.rc1199213531@nixpkgs.nixlore.dev>
References: <231483@nixpkgs.nixlore.dev> <231483.rc1199213531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231483#discussion_r1308132035
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
> @@ -29,131 +17,54 @@ let
> [...]
> -        fi
> -      done
> +    mkdir -p $out/bin
> +    mv $built $out/app
> 
> -      runHook postInstall
> -    '';
> +    for f in $(find $out/app -iname "*.desktop" -type f); do

ah totally missed this. most of this is hackery from my first packaging attempts. try to remove some and see if things break.

library files need to be executable, but some weren't. maybe that is fixed now.

as for the ln that's mostly duct tape.

desktop files: i think was firmware-updater that puts them there
