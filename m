From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openshot-qt: enable on darwin
Date: Wed, 11 Nov 2020 15:13:09 +0000
Message-ID: <103339.rc521426786@nixpkgs.nixlore.dev>
In-Reply-To: <103339.rc521202318@nixpkgs.nixlore.dev>
References: <103339@nixpkgs.nixlore.dev> <103339.rc521202318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103339#discussion_r521426786
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/openshot-qt/libopenshot-audio.nix b/pkgs/applications/video/openshot-qt/libopenshot-audio.nix
> @@ -15,8 +19,12 @@ stdenv.mkDerivation rec {
> [...]
>    [ pkgconfig cmake doxygen ];
>  
> -  buildInputs =
> -  [ alsaLib libX11 libXft libXrandr libXinerama libXext libXcursor ];
> +  buildInputs = optionals stdenv.isLinux [ alsaLib ]
> +    ++ (if stdenv.isDarwin then
> +      [ zlib AGL Cocoa Foundation ]
> +    else

Sure.
