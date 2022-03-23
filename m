From: "rbreslow" <rbreslow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcm2niix: add support for configuring optional compile-time modules
Date: Wed, 23 Mar 2022 18:13:57 +0000
Message-ID: <165477.rc833582763@nixpkgs.nixlore.dev>
In-Reply-To: <165477.patch.d1c3fea7ecbe@nixpkgs.nixlore.dev>
References: <165477@nixpkgs.nixlore.dev> <165477.patch.d1c3fea7ecbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165477#discussion_r833582763
X-GitHub-Login: rbreslow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/dcm2niix/default.nix b/pkgs/applications/science/biology/dcm2niix/default.nix
> @@ -17,7 +24,23 @@ stdenv.mkDerivation rec {
> [...]
> +    ] ++ lib.optional withJpegLs [
> +      "-DUSE_JPEGLS=ON"
> +    ] ++ lib.optional withOpenJpeg [
> +      "-DUSE_OPENJPEG=ON"
> +      "-DOpenJPEG_DIR=${openjpeg}/lib/${openjpeg.pname}-${lib.versions.majorMinor openjpeg.version}"
> +    ] ++ lib.optional withSystemZlib [
> +      "-DZLIB_IMPLEMENTATION=System"
> +    ];

The "official" build process uses a fork of Cloudflare's zlib fork:

- https://github.com/rordenlab/dcm2niix/blob/002ebcdb9b2a87de7b883e9ddada3963a1cc2327/.travis.yml#L29
- https://github.com/rordenlab/dcm2niix/blob/2bf2e482aec8e9959c6bd8e833cdccba3607c617/SuperBuild/External-CLOUDFLARE-ZLIB.cmake

Rather than fall back to the included miniZ zlib implementation, I thought it'd be best to bridge the gap and use the zlib included with NixOS.
