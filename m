From: "fps" <fps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Xonotic fix 2
Date: Tue, 29 Dec 2020 07:30:10 +0000
Message-ID: <90282.rc549599115@nixpkgs.nixlore.dev>
In-Reply-To: <90282.rc549560396@nixpkgs.nixlore.dev>
References: <90282@nixpkgs.nixlore.dev> <90282.rc549560396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90282#discussion_r549599115
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xonotic/default.nix b/pkgs/games/xonotic/default.nix
> @@ -62,7 +62,7 @@ let
>        sha256 = "0axxw04fyz6jlfqd0kp7hdrqa0li31sx1pbipf2j5qp9wvqicsay";
>      };
>  
> -    buildInputs = [ unzip libjpeg zlib libvorbis curl ]
> +    buildInputs = [ unzip libjpeg zlib gmp libvorbis libtheora curl libpng freetype ]

Good question. I suppose not. I was told in the chat yesterday about the nifty `-developer` option for the executables which tells us what libraries are being attempted to be loaded. Here's the output for the dedicated and sdl-variant (glx doesn't get built on my system):

xonotic-dedicated:
<pre>
Trying to load library... "libd0_blind_id.so.0" - loaded.
Trying to load library... "libd0_rijndael.so.0" - loaded.
Trying to load library... "libcurl.so.4" - loaded.
Skeletal animation uses SSE code path
Trying to load library... "libode.so.3" "libode.so.2" "libode.so.1" "/home/fps/.nix-profile/bin/libode.so.3" "/home/fps/.nix-profile/bin/libode.so.2" "/home/fps/.nix-profile/bin/libode.so.1" - failed.
</pre>

xonotic-sdl:
<pre>
Trying to load library... "libd0_blind_id.so.0" - loaded.
Trying to load library... "libd0_rijndael.so.0" - loaded.
Trying to load library... "libcurl.so.4" - loaded.
Skeletal animation uses SSE code path
Trying to load library... "libode.so.3" "libode.so.2" "libode.so.1" "/home/fps/.nix-profile/bin/libode.so.3" "/home/fps/.nix-profile/bin/libode.so.2" "/home/fps/.nix-profile/bin/libode.so.1" - failed.
Initializing client
Couldn't load gfx/palette.lmp, falling back on internal palette
DPSOFTRAST available (SSE2 instructions detected)
Failed to init SDL joystick subsystem:
Trying to load library... "libvorbis.so.0" - loaded.
Trying to load library... "libvorbisfile.so.3" - loaded.
Trying to load library... "libogg.so.0" - loaded.
Trying to load library... "libtheora.so.0" - loaded.
Trying to load library... "libvorbis.so.0" - loaded.
Trying to load library... "libvorbisenc.so.2" - loaded.
Trying to load library... "libavw.so.1" "libavw.so" "/home/fps/.nix-profile/bin/libavw.so.1" "/home/fps/.nix-profile/bin/libavw.so" - failed.
</pre>

It seems I was still missing ODE and AVW which might be required for some features..
