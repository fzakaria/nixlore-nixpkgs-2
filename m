From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bump (lib)sidplayfp
Date: Sun, 28 Mar 2021 11:51:47 +0000
Message-ID: <116826.rc602869476@nixpkgs.nixlore.dev>
In-Reply-To: <116826.rc602642639@nixpkgs.nixlore.dev>
References: <116826@nixpkgs.nixlore.dev> <116826.rc602642639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116826#discussion_r602869476
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mpg123/default.nix b/pkgs/applications/audio/mpg123/default.nix
> @@ -18,7 +21,8 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ makeWrapper ];
>  
> -  buildInputs = [ perl ] ++ lib.optional (!stdenv.isDarwin) alsaLib;
> +  buildInputs = [ perl ] ++ lib.optional (!stdenv.isDarwin) alsaLib

Seems pointless to me… I think the mpg123 derivation has other problems that I'd rather address:

> ```
>   Modules ................. enabled
>   Checked audio modules ... alsa tinyalsa oss coreaudio sndio sun win32 win32_wasapi os2 esd jack portaudio pulse sdl nas arts openal dummy
>   Detected audio support .. alsa oss dummy
>   Default output module ... alsa
> ```

I'll prolly drop the mpg123 changes and just make a new PR for bump & refactoring, it pulls in alot of rebuilds that I really don't care about in this PR and sidplay builds fine with out123's dummy driver.
