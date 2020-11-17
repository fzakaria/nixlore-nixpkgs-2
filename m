From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freeswitch: 1.10.3 -> 1.10.5
Date: Tue, 17 Nov 2020 01:30:55 +0000
Message-ID: <96987.rc524826322@nixpkgs.nixlore.dev>
In-Reply-To: <96987.rc482744153@nixpkgs.nixlore.dev>
References: <96987@nixpkgs.nixlore.dev> <96987.rc482744153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96987#discussion_r524826322
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spandsp/default.nix b/pkgs/development/libraries/spandsp/default.nix
> @@ -1,23 +1,24 @@
> -{stdenv, fetchurl, audiofile, libtiff}:
> +{ stdenv, fetchFromGitHub, audiofile, libtiff, autoreconfHook }:
>  stdenv.mkDerivation rec {
> -  version = "0.0.6";
> +  version = "3.0.0";

I checked again. The only other things using `spandsp` are:
- pkgs/development/libraries/gstreamer/bad/default.nix
- pkgs/applications/networking/instant-messengers/baresip/default.nix

Which both seem to compile fine with this update. So I'd actually rather *not* duplicate this.
