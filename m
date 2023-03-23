From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_6: init at 6.0
Date: Thu, 23 Mar 2023 11:37:41 +0000
Message-ID: <222549.rc1146053526@nixpkgs.nixlore.dev>
In-Reply-To: <222549.rc1145241398@nixpkgs.nixlore.dev>
References: <222549@nixpkgs.nixlore.dev> <222549.rc1145241398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222549#discussion_r1146053526
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -539,7 +539,7 @@ stdenv.mkDerivation (finalAttrs: {
>    # TODO This was always in buildInputs before, why?
>    buildInputs = optionals withFullDeps [ libdc1394 ]
>    ++ optionals (withFullDeps && !stdenv.isDarwin) [ libraw1394 ] # TODO where does this belong to
> -  ++ optionals (withNvdec || withNvenc) [ nv-codec-headers ]
> +  ++ optionals (withNvdec || withNvenc) [ nv-codec-headers-11 ]

I'm now taking both nv-codec-headers and nv-codec-headers-11 as arguments, and only use the -11 variant on 6+, which keeps ffmpeg-4/5 untouched.
