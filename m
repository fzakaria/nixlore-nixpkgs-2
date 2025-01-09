From: "peteringram0" <peteringram0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Docker Desktop
Date: Thu, 09 Jan 2025 12:21:30 +0000
Message-ID: <228972.c2580023710@nixpkgs.nixlore.dev>
In-Reply-To: <228972@nixpkgs.nixlore.dev>
References: <228972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228972#issuecomment-2580023710
X-GitHub-Login: peteringram0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've been looking into this a bit and I've come up with this so far (`pkgs/by-name/do/docker-desktop/package.nix`):
> 
> ```nix
> { stdenv
> , fetchurl
> , autoPatchelfHook
> , makeWrapper
> , dpkg
> , libseccomp
> , libcap_ng
> , alsa-lib
> , nss
> , gtk3
> , mesa
> , lib
> ,
> }:
> stdenv.mkDerivation rec {
>   pname = "docker-desktop";
>   version = "4.34.0";
>   revision = 165256;
> 
>   src = fetchurl {
>     url = "https://desktop.docker.com/linux/main/amd64/${toString revision}/${pname}-amd64.deb?utm_source=nixpkgs";
>     sha256 = "sha256-qFepUUftBj7GgM2ZIiY8GjhAy16RRPjg2oW1pgbSYYk=";
>   };
> 
>   nativeBuildInputs = [
>     dpkg
>     autoPatchelfHook
>     makeWrapper
>   ];
> 
>   buildInputs = [
>     libseccomp
>     libcap_ng
>     alsa-lib
>     nss
>     gtk3
>     mesa
>   ];
> 
>   sourceRoot = ".";
>   unpackPhase = ''
>     ${dpkg}/bin/dpkg-deb -x $src .
>   '';
> 
>   installPhase = ''
>     runHook preInstall
> 
>     mkdir -p $out
>     cp -r * $out
> 
>     runHook postInstall
>   '';
> ```
> 
> It has a few errors though, mainly that it doesn't configure the [systemd service](https://docs.docker.com/desktop/install/debian/#launch-docker-desktop).
> 
> I'm still a little new to contributing to nixpkgs, any help would be very much appreciated! :)

Is there a MR for this? Thanks for including under docker init but would be good to have docker desktop as a separate package.
