From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcm2niix: add support for configuring optional compile-time modules
Date: Sun, 27 Mar 2022 10:21:28 +0000
Message-ID: <165477.rc835884658@nixpkgs.nixlore.dev>
In-Reply-To: <165477.rc833582763@nixpkgs.nixlore.dev>
References: <165477@nixpkgs.nixlore.dev> <165477.rc833582763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165477#discussion_r835884658
X-GitHub-Login: SuperSandro2000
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

Oh, if there is an actual use case for the vendored zlib we should name the option something like ``withCloudflareZlib`` or something that indicates the better performance.
