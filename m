From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ffmpeg: merge ffmpeg and ffmpeg-full
Date: Sun, 08 Jan 2023 14:11:50 +0000
Message-ID: <204198.rc1064149723@nixpkgs.nixlore.dev>
In-Reply-To: <204198.rc1063888710@nixpkgs.nixlore.dev>
References: <204198@nixpkgs.nixlore.dev> <204198.rc1063888710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204198#discussion_r1064149723
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -334,8 +334,9 @@ stdenv.mkDerivation rec {
>    pname = "ffmpeg" + (if ffmpegVariant == "minimal" then "" else "-${ffmpegVariant}");
>    inherit version;
>  
> -  src = fetchurl {
> -    url = "https://www.ffmpeg.org/releases/ffmpeg-${version}.tar.bz2";
> +  src = fetchgit {

Yes, it is more desirable to build from the actual source not the source + whatever manual steps? + compressed into a tarball.

I've had to try a different rev at least once already.

Asked the other way around, why should we keep using the tarballs?
