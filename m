From: "rbreslow" <rbreslow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcm2niix: add support for configuring optional compile-time modules
Date: Wed, 30 Mar 2022 17:50:08 +0000
Message-ID: <165477.rc838813962@nixpkgs.nixlore.dev>
In-Reply-To: <165477.rc833582763@nixpkgs.nixlore.dev>
References: <165477@nixpkgs.nixlore.dev> <165477.rc833582763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165477#discussion_r838813962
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

> Distros almost always devendor libraries because they are more often than not horrible out of date and though miss security patches which you also don't want to apply in several places.

This makes sense—100%. I suppose I fear that Miniz is a separate codebase than zlib. It's an alternative library that implements the zlib RFC. So, we're assuming liability by devendoring the library and switching to NixOS's zlib implementation. There could be subtle nuances between the Miniz zlib, NixOS's zlib, and this Cloudflare fork supported by the upstream repo. And, dcm2niix doesn't have a test suite, so there's no low-effort way to verify that things still work.

BTW, I appreciate the discussion and your time 🙂.

It sounds like our options are:

1) Assume the liability. Switch to NixOS's zlib. Hope that it's compatible with dcm2niix and users of the package don't encounter any nuance.
2) Bring in Cloudflare's Zlib to Nixpkgs and add an option called `withCloudflareZlib`. However, dcm2niix uses a frozen fork of Cloudflare's Zlib, so incompatibilities could crop up if we packaged a newer version in the distro.

I'm leaning towards #1 to get this out the door, but I'm also nervous about using this tool in our production environment with that enabled by default.
