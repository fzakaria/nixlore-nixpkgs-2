From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauon: 7.2.1 -> 7.3.1
Date: Wed, 13 Jul 2022 09:48:38 +0000
Message-ID: <181290.rc919877235@nixpkgs.nixlore.dev>
In-Reply-To: <181290.patch.14306d781262@nixpkgs.nixlore.dev>
References: <181290@nixpkgs.nixlore.dev> <181290.patch.14306d781262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181290#discussion_r919877235
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tauon/default.nix b/pkgs/applications/audio/tauon/default.nix
> @@ -100,6 +99,7 @@ stdenv.mkDerivation rec {
>  
>    makeWrapperArgs = [
>      "--prefix PATH : ${lib.makeBinPath [ffmpeg]}"
> +    "--prefix LD_LIBRARY_PATH : ${pulseaudio}/lib"

Can we avoid this? Setting LD_LIBRARY_PATH is not that pure.
