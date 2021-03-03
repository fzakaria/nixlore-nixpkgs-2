From: "adamlwgriffiths" <adamlwgriffiths@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: init at 3.5.0
Date: Wed, 03 Mar 2021 05:04:55 +0000
Message-ID: <98030.rc586113385@nixpkgs.nixlore.dev>
In-Reply-To: <98030.rc585678919@nixpkgs.nixlore.dev>
References: <98030@nixpkgs.nixlore.dev> <98030.rc585678919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98030#discussion_r586113385
X-GitHub-Login: adamlwgriffiths
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/raylib/default.nix b/pkgs/development/libraries/raylib/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    ++ lib.optional pulseSupport libpulseaudio;
> +
> +  # https://github.com/raysan5/raylib/wiki/CMake-Build-Options
> +  cmakeFlags = [
> +    "-DUSE_EXTERNAL_GLFW=ON"
> +    "-DSHARED=ON"
> +    "-DBUILD_EXAMPLES=OFF"
> +  ] ++ lib.optional includeEverything "-DINCLUDE_EVERYTHING=ON";

These defines enable support for writing to stdout the various image file formats. Relevant code is here: [stb_image_write.h](https://github.com/raysan5/raylib/blob/82d61a5875c4a7eaa4c8caf9ed3b19a8441eb258/src/external/stb_image_write.h).

[stb_image.h](https://github.com/raysan5/raylib/blob/82d61a5875c4a7eaa4c8caf9ed3b19a8441eb258/src/external/stb_image.h) handles the reading of various images and always supports those file formats regardless of whether or not these defines are set.

There are no extra dependencies to enable this functionality.
