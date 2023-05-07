From: "gregod" <gregod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] photoprism: 221118-e58fee0fb -> 230603-378d4746a
Date: Sun, 07 May 2023 20:50:28 +0000
Message-ID: <230373.rc1186912377@nixpkgs.nixlore.dev>
In-Reply-To: <230373.rc1186896047@nixpkgs.nixlore.dev>
References: <230373@nixpkgs.nixlore.dev> <230373.rc1186896047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230373#discussion_r1186912377
X-GitHub-Login: gregod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/photoprism/default.nix b/pkgs/servers/photoprism/default.nix
> @@ -62,6 +62,8 @@ stdenv.mkDerivation {
>        --set PHOTOPRISM_RAWTHERAPEE_BIN ${rawtherapee}/bin/rawtherapee-cli \
>        --set PHOTOPRISM_HEIFCONVERT_BIN ${libheif}/bin/heif-convert \
>        --set PHOTOPRISM_FFMPEG_BIN ${ffmpeg}/bin/ffmpeg \
> +      --set PHOTOPRISM_IMAGEMAGICK_BIN ${imagemagick}/bin/convert \
> +      --set PHOTOPRISM_RSVGCONVERT_BIN ${librsvg}/bin/rsvg-convert \

The functionality for both was newly introduced within this release. 

I agree that the svg converter is optional, especially since it is a non community-edition feature. Imagemagic, however, is also used to fix invalid jpgs that the golang library has trouble with (https://github.com/photoprism/photoprism/issues/2463). I feel that this is closer to a core functionality that should be enabled by default. In my personal library this affects quite a few files.

My suggestion would be: 
- Keep only imagemagic in this PR 
- Create a separate PR/discussion on how to handle such optional dependencies. I think similar concerns can be raised for rawtherapee, which is quite heavy and (as far as i understand it) primarily used as a fallback raw converter if darktable fails.  (We could either parameterize the package, or leave the binary configuration to the nixos module which can dynamically include the tools based on the settings)
