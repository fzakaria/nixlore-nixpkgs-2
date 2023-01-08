From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ffmpeg: merge ffmpeg and ffmpeg-full
Date: Sun, 08 Jan 2023 16:36:36 +0000
Message-ID: <204198.rc1064170799@nixpkgs.nixlore.dev>
In-Reply-To: <204198.rc1063888710@nixpkgs.nixlore.dev>
References: <204198@nixpkgs.nixlore.dev> <204198.rc1063888710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204198#discussion_r1064170799
X-GitHub-Login: AndersonTorres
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

> Asked the other way around, why should we keep using the tarballs?

First, I am not suggesting that tarballs should be mandatory. I am merely asking why the trending changed here specifically.

Second, usually the tarballs need less dependencies: a fetchurl/curl versus fetchgit/git to begin with.

Third, sometimes the tarballs are preprocessed in order to simplify the building. Indeed in Nixpkgs we have `autoreconfHook` because sources grabbed from Git regularly expose its building scripts.

And fourth, this is irrelevant, but since you ask, here is your answer.
