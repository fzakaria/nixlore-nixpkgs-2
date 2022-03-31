From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] space-cadet-pinball: fix darwin build
Date: Thu, 31 Mar 2022 01:42:50 +0000
Message-ID: <166506.rc839100650@nixpkgs.nixlore.dev>
In-Reply-To: <166506.patch.d066c1229893@nixpkgs.nixlore.dev>
References: <166506@nixpkgs.nixlore.dev> <166506.patch.d066c1229893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166506#discussion_r839100650
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/space-cadet-pinball/default.nix b/pkgs/games/space-cadet-pinball/default.nix
> @@ -38,15 +38,21 @@ stdenv.mkDerivation rec {
> [...]
>      install ${assets}/*.{DAT,DOC,MID,BMP,INF} ${assets}/Sounds/*.WAV $out/lib/SpaceCadetPinball
>  
>      # Assets are loaded from the directory of the program is stored in
>      # https://github.com/k4zmu2a/SpaceCadetPinball/blob/de13d4e326b2dfa8e6dfb59815c0a8b9657f942d/SpaceCadetPinball/winmain.cpp#L119
> -    mv $out/bin/SpaceCadetPinball $out/lib/SpaceCadetPinball
> +    cp ../bin/SpaceCadetPinball $out/bin
> +    cp $out/bin/SpaceCadetPinball $out/lib/SpaceCadetPinball
>      makeWrapper $out/lib/SpaceCadetPinball/SpaceCadetPinball $out/bin/SpaceCadetPinball

I know its already merged but im curious, how is this different from what was previously done? 

Namely, cmake already places the binary in $out/bin, there is no need to copy after the fact. Also, the prebuild phase....
