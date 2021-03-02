From: "adamlwgriffiths" <adamlwgriffiths@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: init at 3.5.0
Date: Tue, 02 Mar 2021 21:47:01 +0000
Message-ID: <98030.rc585933254@nixpkgs.nixlore.dev>
In-Reply-To: <98030.rc585678919@nixpkgs.nixlore.dev>
References: <98030@nixpkgs.nixlore.dev> <98030.rc585678919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98030#discussion_r585933254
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

Enables all the optional image codecs.

https://github.com/raysan5/raylib/wiki/CMake-Build-Options

Binary Option | Description | Default Value
-- | -- | --
INCLUDE_EVERYTHING | Include all optional off-by-default formats in build | OFF
SUPPORT_FILEFORMAT_PNG | Support loading PNG as textures | ON
SUPPORT_FILEFORMAT_DDS | Support loading DDS as textures | ON
SUPPORT_FILEFORMAT_HDR | Support loading HDR as textures | ON
SUPPORT_FILEFORMAT_KTX | Support loading KTX as textures | ON
SUPPORT_FILEFORMAT_ASTC | Support loading ASTC as textures | ON
SUPPORT_FILEFORMAT_BMP | Support loading BMP as textures | OFF
SUPPORT_FILEFORMAT_TGA | Support loading TGA as textures | OFF
SUPPORT_FILEFORMAT_JPG | Support loading JPG as textures | OFF
SUPPORT_FILEFORMAT_GIF | Support loading GIF as textures | OFF
SUPPORT_FILEFORMAT_PSD | Support loading PSD as textures | OFF
SUPPORT_FILEFORMAT_PKM | Support loading PKM as textures | OFF
SUPPORT_FILEFORMAT_PVR | Support loading PVR as textures | OFF
SUPPORT_FILEFORMAT_OBJ | Support loading OBJ file format | ON
SUPPORT_FILEFORMAT_MTL | Support loading MTL file format | ON
