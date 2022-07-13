From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauon: 7.2.1 -> 7.3.1
Date: Wed, 13 Jul 2022 10:32:20 +0000
Message-ID: <181290.rc919922944@nixpkgs.nixlore.dev>
In-Reply-To: <181290.rc919877235@nixpkgs.nixlore.dev>
References: <181290@nixpkgs.nixlore.dev> <181290.rc919877235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181290#discussion_r919922944
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tauon/default.nix b/pkgs/applications/audio/tauon/default.nix
> @@ -100,6 +99,7 @@ stdenv.mkDerivation rec {
>  
>    makeWrapperArgs = [
>      "--prefix PATH : ${lib.makeBinPath [ffmpeg]}"
> +    "--prefix LD_LIBRARY_PATH : ${pulseaudio}/lib"

It is possible if we 1) patch `phazor.c` to completely rewrite the `#define`s for miniaudio and 2) patch `compile-phazor.sh` or call gcc manually in the postBuild script of the derivation, bypassing the upstream build script entirely.

This just seemed like the solution with less work and less future maintenance burden.
