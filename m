From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k40-whisperer: Add desktop item
Date: Fri, 28 Jul 2023 18:03:46 +0000
Message-ID: <245437.rc1277925784@nixpkgs.nixlore.dev>
In-Reply-To: <245437.patch.4ec52ba71f9a@nixpkgs.nixlore.dev>
References: <245437@nixpkgs.nixlore.dev> <245437.patch.4ec52ba71f9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245437#discussion_r1277925784
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/k40-whisperer/default.nix b/pkgs/applications/misc/k40-whisperer/default.nix
> @@ -46,14 +48,29 @@ in stdenv.mkDerivation rec {
> [...]
> +    gm convert "$out/scorchworks.ico" "$out/share/icons/hicolor/128x128/apps/scorchworks.png"
>  
>      makeWrapper '${pythonEnv.interpreter}' $out/bin/k40-whisperer \
>        --add-flags $out/k40_whisperer.py \
>        --prefix PYTHONPATH : $out
>    '';
>  
> +  desktopItem = makeDesktopItem {

Move this into a let binding please. I know you can put anything into `mkDerivation` and it will magically show up as shell variable in the build script, however this is horrible and should never have been possible in the first place and I really hope we'll get a sane mkDerivation one day …
