From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ffmpeg: merge ffmpeg and ffmpeg-full
Date: Sun, 08 Jan 2023 14:10:03 +0000
Message-ID: <204198.rc1064149436@nixpkgs.nixlore.dev>
In-Reply-To: <204198.rc1063887339@nixpkgs.nixlore.dev>
References: <204198@nixpkgs.nixlore.dev> <204198.rc1063887339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204198#discussion_r1064149436
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -692,16 +692,10 @@ stdenv.mkDerivation rec {
> [...]
> -        licenses.gpl2Plus
> -      else
> -        licenses.lgpl21Plus
> -    );
> +    license = with licenses; [ lgpl21Plus ]
> +      ++ optional withGPL gpl2Plus
> +      ++ optional withGPLv3 gpl3
> +      ++ optional withUnfree unfreeRedistributable;

I don't see why. It's not like the lgpl code suddenly becomes GPL3 when you include GPL3 libraries.
