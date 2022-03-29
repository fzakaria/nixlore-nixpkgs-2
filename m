From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcm2niix: add support for configuring optional compile-time modules
Date: Tue, 29 Mar 2022 22:07:52 +0000
Message-ID: <165477.rc837949133@nixpkgs.nixlore.dev>
In-Reply-To: <165477.rc833582763@nixpkgs.nixlore.dev>
References: <165477@nixpkgs.nixlore.dev> <165477.rc833582763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165477#discussion_r837949133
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

Distros almost always devendor libaries because they are more often than not horrible out of date and though miss security patches which you also don't want to apply in several places.

> However, there's no Nix package for that.

We can add one for it. As far as I understood it, it should be a drop in replacement hence we also don't need to thorough testing.
