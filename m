From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: migrate away from ffmpeg_3
Date: Mon, 26 Apr 2021 09:35:36 +0000
Message-ID: <120705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120705
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ffmpeg_3` has many open vulnerabilities (see #94003 and #120372). There seems to be no effort to add patches for these, so we should drop `ffmpeg_3` or at least mark it as insecure.
In https://github.com/NixOS/nixpkgs/pull/89264, `ffmpeg_3` was made the de facto default by making every package that depends on `ffmpeg` depend on `ffmpeg_3` instead. I think that was a bad idea given that the Ffmpeg packages aren't well maintained.
Most packages should build just fine with `ffmpeg` but someone needs to test them.

~Is there an easy way to obtain a list of packages using `ffmpeg_3` and ping their maintainers?~

cc @doronbehar @codyopel

Here's a list of affected packages:

- [x] aegisub (https://github.com/NixOS/nixpkgs/pull/120802)
- [x] airtame (https://github.com/NixOS/nixpkgs/pull/155539)
- [x] ardour (https://github.com/NixOS/nixpkgs/pull/123930)
- [x] attract-mode (https://github.com/NixOS/nixpkgs/pull/126354)
- [x] avxsynth (https://github.com/NixOS/nixpkgs/pull/123478)
- [x] baresip (https://github.com/NixOS/nixpkgs/pull/123480)
- [x] bitwig-studio1 (https://github.com/NixOS/nixpkgs/pull/121283)
- [x] bitwig-studio3 (https://github.com/NixOS/nixpkgs/pull/121283)
- [x] bombono (https://github.com/NixOS/nixpkgs/pull/121289)
- [x] capture (https://github.com/NixOS/nixpkgs/pull/123491)
- [x] cfdg (https://github.com/NixOS/nixpkgs/pull/123340)
- [x] clipgrab (https://github.com/NixOS/nixpkgs/pull/122751)
- [x] deadbeef (https://github.com/NixOS/nixpkgs/pull/123460)
- [x] devede (https://github.com/NixOS/nixpkgs/pull/123465)
- [x] dr14_tmeter (#125241)
- [x] dvd-slideshow (https://github.com/NixOS/nixpkgs/pull/123489)
- [x] ffms (https://github.com/NixOS/nixpkgs/pull/120846)
- [x] gnomecast (https://github.com/NixOS/nixpkgs/pull/122626)
- [x] goldendict (https://github.com/NixOS/nixpkgs/pull/123527)
- [x] gopro (https://github.com/NixOS/nixpkgs/pull/123795)
- [x] grass (@mpickering)
- [x] haskellPackages.cut-the-crap (https://github.com/NixOS/nixpkgs/pull/123350)
- [x] hedgewars (https://github.com/NixOS/nixpkgs/pull/121851)
- [x] oraclejdk (https://github.com/NixOS/nixpkgs/pull/123513)
- [x] k3b (https://github.com/NixOS/nixpkgs/pull/121256)
- [x] kid3 (https://github.com/NixOS/nixpkgs/pull/120802)
- [x] libextractor (https://github.com/NixOS/nixpkgs/pull/123344)
- [x] libgroove (@andrewrk)
- [x] liblinphone (https://github.com/NixOS/nixpkgs/pull/123366)
- [x] libsForQt5.libopenshot (https://github.com/NixOS/nixpkgs/pull/120600)
- [x] libsForQt5.qtwebengine (https://github.com/NixOS/nixpkgs/pull/120646)
- [x] libvdpau-va-gl (https://github.com/NixOS/nixpkgs/pull/123757)
- [x] lightspark (https://github.com/NixOS/nixpkgs/pull/124330)
- [x] linphone (https://github.com/NixOS/nixpkgs/pull/123366)
- [x] makemkv (#121475)
- [x] manim (https://github.com/NixOS/nixpkgs/pull/123799)
- [x] mediastreamer (https://github.com/NixOS/nixpkgs/pull/123366)
- [x] mediatomb (https://github.com/NixOS/nixpkgs/pull/123487)
- [x] megacmd (https://github.com/NixOS/nixpkgs/pull/123711)
- [x] megasync (https://github.com/NixOS/nixpkgs/pull/121236)
- [x] mgba (https://github.com/NixOS/nixpkgs/pull/120802)
- [x] minidlna (https://github.com/NixOS/nixpkgs/pull/121089)
- [x] moc (https://github.com/NixOS/nixpkgs/pull/123486)
- [x] moonlight-embedded (#121849)
- [x] musikcube (https://github.com/NixOS/nixpkgs/pull/121285)
- [x] natron (@puffnfresh)
- [x] nginxModules.video-thumbextractor (https://github.com/NixOS/nixpkgs/pull/123881)
- [x] nginxModules.vod (https://github.com/NixOS/nixpkgs/pull/142114)
- [x] nixos/modules/programs/ccache.nix
- [x] nwjs (https://github.com/NixOS/nixpkgs/pull/123796)
- [x] opencv2 (https://github.com/NixOS/nixpkgs/pull/123365)
- [x] opencv3 (https://github.com/NixOS/nixpkgs/pull/123365)
- [x] opencv4 (https://github.com/NixOS/nixpkgs/pull/123365)
- [x] openjfx11 (https://github.com/NixOS/nixpkgs/pull/123500)
- [x] openmw (#123607)
- [x] openrw (https://github.com/NixOS/nixpkgs/pull/141997)
- [x] openscenegraph (https://github.com/NixOS/nixpkgs/pull/121284)
- [x] oven-media-engine (https://github.com/NixOS/nixpkgs/pull/155537)
- [x] pangolin (https://github.com/NixOS/nixpkgs/pull/120735)
- [x] peek (https://github.com/NixOS/nixpkgs/pull/121812)
- [x] pianobar (https://github.com/NixOS/nixpkgs/pull/121486)
- [x] ppsspp (https://github.com/NixOS/nixpkgs/pull/120802)
- [x] pqiv (https://github.com/NixOS/nixpkgs/pull/121480)
- [x] privateer (https://github.com/NixOS/nixpkgs/pull/123483)
- [x] python2Packages.sipsimple (@pSub)
- [x] python2Packages.thumbor (https://github.com/NixOS/nixpkgs/pull/121257)
- [x] python3Packages.ha-ffmpeg (https://github.com/NixOS/nixpkgs/pull/121187)
- [x] python3Packages.imageio (https://github.com/NixOS/nixpkgs/pull/121257)
- [x] python3Packages.infoqscraper (https://github.com/NixOS/nixpkgs/pull/121257)
- [x] python3Packages.stytra (https://github.com/NixOS/nixpkgs/pull/121257)
- [x] qstopmotion (https://github.com/NixOS/nixpkgs/pull/123477)
- [x] renpy (https://github.com/NixOS/nixpkgs/pull/123464)
- [x] retroArchCores (https://github.com/NixOS/nixpkgs/pull/123842)
- [x] retroarchBare (https://github.com/NixOS/nixpkgs/pull/123514)
- [x] retroshare (https://github.com/NixOS/nixpkgs/pull/123345)
- [x] ring-daemon (@Radvendii @olynch)
- [x] spotify (https://github.com/NixOS/nixpkgs/pull/121468)
- [x] squeezelite (#122336)
- [x] togglesg-download (dropped)
- [x] tvheadend (https://github.com/NixOS/nixpkgs/pull/135662)
- [x] ultrastardx (https://github.com/NixOS/nixpkgs/pull/123416)
- [x] vdrPlugins.vaapidevice (https://github.com/NixOS/nixpkgs/pull/142141)
- [x] vivaldi (https://github.com/NixOS/nixpkgs/pull/123341)
- [x] wxSVG (https://github.com/NixOS/nixpkgs/pull/120802)
- [x] xineLib (https://github.com/NixOS/nixpkgs/pull/120802)
- [x] xscast (https://github.com/NixOS/nixpkgs/pull/123475)
- [x] yaxg (https://github.com/NixOS/nixpkgs/pull/123474)
- [x] yle-dl (https://github.com/NixOS/nixpkgs/pull/120773)
- [x] zoneminder (https://github.com/NixOS/nixpkgs/pull/123343)
- [x] amarok (https://github.com/NixOS/nixpkgs/pull/120657)
- [x] cantata (https://github.com/NixOS/nixpkgs/pull/120837)
- [x] carla (https://github.com/NixOS/nixpkgs/pull/121076)
- [x] ffmpeg-normalize (https://github.com/NixOS/nixpkgs/pull/120848)
- [x] get_iplayer (https://github.com/NixOS/nixpkgs/pull/120863)
- [x] libsForQt5.kfilemetadata (https://github.com/NixOS/nixpkgs/pull/120842)
- [x] mplayer (https://github.com/NixOS/nixpkgs/pull/120643)
- [x] python3Packages.ffmpeg-python (https://github.com/NixOS/nixpkgs/pull/120782)
- [x] qmmp (#120771)
- [x] qtox (https://github.com/NixOS/nixpkgs/pull/120839)
- [x] r128gain (https://github.com/NixOS/nixpkgs/pull/120783)
- [x] ripgrep-all (https://github.com/NixOS/nixpkgs/pull/120831)
- [x] streamlink (https://github.com/NixOS/nixpkgs/pull/120601)
- [x] tor-browser-bundle-bin (https://github.com/NixOS/nixpkgs/pull/120653)

Please remove the list of maintainers from packages that are done because GitHub won't allow me to ping more than a certain number of people.

script that I used to generate this list
The manually obtained file `packages` contains one attribute per line.
```bash
pkgs=$(cat packages)
for pkg in $pkgs; do
    pings=$(nix eval "(with import ./. { }; lib.concatStringsSep \" \" (map (m: \"@\" + m.github) ($pkg.meta.maintainers or [ ])))" --raw)
    if [ -z "$pings" ]; then
        echo "- [ ] $pkg" >> packages-with-maintainers
    else
        echo "- [ ] $pkg ($pings)" >> packages-with-maintainers
    fi
done
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120705
