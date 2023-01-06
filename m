From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ffmpeg: merge ffmpeg and ffmpeg-full
Date: Fri, 06 Jan 2023 23:48:39 +0000
Message-ID: <204198.rc1063887339@nixpkgs.nixlore.dev>
In-Reply-To: <204198.r1239533863@nixpkgs.nixlore.dev>
References: <204198@nixpkgs.nixlore.dev> <204198.r1239533863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204198#discussion_r1063887339
X-GitHub-Login: AndersonTorres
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

This license specifically should be kept as before: `if withUnfree then unfreeRedistributable else ...`
