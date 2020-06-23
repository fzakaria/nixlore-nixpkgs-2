From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets: add flask with enableZero
Date: Tue, 23 Jun 2020 04:36:55 +0000
Message-ID: <91187.rc443956390@nixpkgs.nixlore.dev>
In-Reply-To: <91187.patch.ddb81f7a4246@nixpkgs.nixlore.dev>
References: <91187@nixpkgs.nixlore.dev> <91187.patch.ddb81f7a4246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91187#discussion_r443956390
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
> @@ -154,7 +157,8 @@ in pythonPackages.buildPythonApplication rec {
>      ++ optional enableMpd           pythonPackages.mpd2
>      ++ optional enableSonosUpdate   pythonPackages.soco
>      ++ optional enableThumbnails    pythonPackages.pyxdg
> -    ++ optional enableWeb           pythonPackages.flask
> +    ++ optional (enableWeb
> +              || enableZero)        pythonPackages.flask

Just a **very** pedantic nitpick (feel free to ignore as you please):
```suggestion
    ++ optional (enableWeb || enableZero) pythonPackages.flask
```
... plus changing all the other lines as well, so that in the end it looks like this (minus the first line of course):
```nix
{x=[ # <- just to avoid weird syntax highlighting :-)

  ] ++ optional enableAbsubmit            essentia-extractor
    ++ optional enableAcoustid            pythonPackages.pyacoustid
    ++ optional (enableFetchart
              || enableEmbyupdate
              || enableKodiupdate
              || enableLoadext
              || enablePlaylist
              || enableSubsonicupdate
              || enableAcousticbrainz)    pythonPackages.requests
    ++ optional enableCheck               plugins.check
    ++ optional enableConvert             ffmpeg_3
    ++ optional enableDiscogs             pythonPackages.discogs_client
    ++ optional enableGmusic              pythonPackages.gmusicapi
    ++ optional enableKeyfinder           keyfinder-cli
    ++ optional enableLastfm              pythonPackages.pylast
    ++ optional enableMpd                 pythonPackages.mpd2
    ++ optional enableSonosUpdate         pythonPackages.soco
    ++ optional enableThumbnails          pythonPackages.pyxdg
    ++ optional enableWeb                 pythonPackages.flask
    ++ optional (enableWeb || enableZero) pythonPackages.flask
    ++ optional enableAlternatives        plugins.alternatives
    ++ optional enableCopyArtifacts       plugins.copyartifacts;
```
