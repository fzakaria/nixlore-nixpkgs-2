From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtheora: Fix compilation when MACOSX_DEPLOYMENT_TARGET=11
Date: Wed, 31 Mar 2021 11:07:31 +0000
Message-ID: <118132.c810979775@nixpkgs.nixlore.dev>
In-Reply-To: <118132@nixpkgs.nixlore.dev>
References: <118132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118132#issuecomment-810979775
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested compilation of all pkgs that depend on this change using nix-shell -p nixpkgs-review --run "nixpkgs-review wip"

I ran this, and got output that doesn't sound great:

```
error: while setting up the build environment: getting attributes of path '/usr/lib/libSystem.B.dylib': No such file or directory
27 packages marked as broken and skipped:
dolphinEmuMaster ghostwriter gnome2.libcanberra-gtk2 gnomecast hydrus libcanberra libcanberra-gtk3 libcanberra_gtk2 libcanberra_gtk3 mirage-im mopidy-musicbox-webclient mpc-qt onionshare-gui opustags privateer ptcollab python38Packages.pyside2 python38Packages.pyside2-tools python38Packages.test-tube python38Packages.tumpa python39Packages.pyside2 python39Packages.pyside2-tools python39Packages.test-tube python39Packages.tumpa qsyncthingtray sl1-to-photon sub-batch

228 packages failed to build:
alass anki bazarr beamerpresenter blender botamusique brewtarget catt cb2bib chatterino2 chiaki chromaprint cmus cool-old-term corrscope cozy curseradio doomseeker dr14_tmeter ezstream fast-cli ffmpeg ffmpeg-full ffmpeg-normalize ffmpeg_2 ffmpeg_3 ffms frostwire get_iplayer gif-for-cli goldendict gopro gst_all_1.gst-devtools gst_all_1.gst-editing-services gst_all_1.gst-libav gst_all_1.gst-plugins-bad gst_all_1.gst-plugins-base gst_all_1.gst-plugins-good gst_all_1.gst-plugins-ugly gst_all_1.gst-rtsp-server handbrake httraqt hydron icecast imgbrd-grabber jellyfin jellyfin_10_5 kristall libgroove libquotient libsForQt5.full libsForQt5.libopenshot libsForQt5.qmltermwidget libsForQt5.qt5.qtlocation libsForQt5.qt5.qtmultimedia libsForQt5.qt5.qtwebengine libsForQt5.qt5.qtwebkit libsForQt5.qt5.qtwebview libsForQt514.full libsForQt514.libopenshot libsForQt514.qmltermwidget libsForQt514.qt5.qtlocation libsForQt514.qt5.qtmultimedia libsForQt514.qt5.qtwebengine libsForQt514.qt5.qtwebkit libsForQt514.qt5.qtwebview libsForQt515.full libsForQt515.libopenshot libsForQt515.qmltermwidget libsForQt515.qt5.qtlocation libsForQt515.qt5.qtmultimedia libsForQt515.qt5.qtwebengine libsForQt515.qt5.qtwebkit libsForQt515.qt5.qtwebview libshout lidarr livepeer lsd2dsl manim mellowplayer merkaartor mindforger mkchromecast mnemosyne mopidy mopidy-iris mopidy-local mopidy-moped mopidy-mopify mopidy-mpd mopidy-mpris mopidy-scrobbler mopidy-somafm mopidy-soundcloud mopidy-spotify mopidy-spotify-tunigo mopidy-subidy mopidy-tunein mopidy-youtube motion mpd mpd-small mplayer mps-youtube mpv mpv-unwrapped musly nethack-qt nmapsi4 notcurses octavePackages.video olive-editor openorienteering-mapper openrw openscad openshot-qt opentoonz ovito pangolin pcsxr phantomjs2 pianobar pidgin pithos plex-media-player plex-mpv-shim purple-matrix python-qt python38Packages.aplpy python38Packages.asdf python38Packages.av python38Packages.batchgenerators python38Packages.dask-image python38Packages.ffmpeg-python python38Packages.glymur python38Packages.gst-python python38Packages.ha-ffmpeg python38Packages.handout python38Packages.image-match python38Packages.imagecorruptions python38Packages.imageio python38Packages.infoqscraper python38Packages.moviepy python38Packages.mpv python38Packages.pafy python38Packages.pims python38Packages.pyacoustid python38Packages.pydub python38Packages.pyqt5_with_qtmultimedia python38Packages.pyqt5_with_qtwebkit python38Packages.pyqtwebengine python38Packages.pyregion python38Packages.pytest-astropy python38Packages.pytest-astropy-header python38Packages.radio_beam python38Packages.reproject python38Packages.runway-python python38Packages.scikitimage python38Packages.slicedimage python38Packages.spectral-cube python38Packages.stytra python38Packages.sunpy python38Packages.tubeup youtubeDL python39Packages.aplpy python39Packages.asdf python39Packages.av python39Packages.batchgenerators python39Packages.dask-image python39Packages.ffmpeg-python python39Packages.glymur python39Packages.gst-python python39Packages.ha-ffmpeg python39Packages.handout python39Packages.image-match python39Packages.imagecorruptions python39Packages.imageio python39Packages.infoqscraper python39Packages.moviepy python39Packages.mpv python39Packages.pafy python39Packages.pims python39Packages.pyacoustid python39Packages.pydub python39Packages.pyqt5_with_qtmultimedia python39Packages.pyqt5_with_qtwebkit python39Packages.pyqtwebengine python39Packages.pyregion python39Packages.pytest-astropy python39Packages.pytest-astropy-header python39Packages.radio_beam python39Packages.reproject python39Packages.runway-python python39Packages.scikitimage python39Packages.slicedimage python39Packages.spectral-cube python39Packages.sunpy python39Packages.tubeup python39Packages.youtube-dl qgo qtbitcointrader qtox quaternion qutebrowser r128gain ripgrep-all sayonara scrcpy sigal sleepyhead somafm-cli stellarium streamlink sumo svtplay-dl tipp10 togglesg-download unpaper untrunc vcs vcsi webmacs wireshark yacreader yle-dl ytcc ytfzf zaz

1 package built:
libtheora

error: build log of '/nix/store/fmqxvs0b5l5dy9ql8c1ngwj1vdi7n0zn-alass-2.0.0.drv' is not available
error: build log of '/nix/store/0hj352i1scg70cxh5gfdykhzih4b2yf5-anki-2.1.15.drv' is not available
error: build log of '/nix/store/6qmz0wbhaslmmkshadspw5qfmbcq962y-bazarr-0.9.2.drv' is not available
error: build log of '/nix/store/klk9rglai3ls7wrg0ck0lr5cxsziqvyf-beamerpresenter-0.1.3.drv' is not available
error: build log of '/nix/store/2068swd2wbw0r7834hqjqpvfqbnrsbi7-blender-2.91.0.drv' is not available
error: build log of '/nix/store/dxpyb6gfp90yrknjiczljnncdyidp8n8-botamusique-unstable-2021-03-13.drv' is not available
error: build log of '/nix/store/h2g6vb345h6376qndshagqvzmx42vcz3-brewtarget-2.3.1.drv' is not available
...
```

but don't know what the expected output is.

If I run, eg, `nix-shell -I nixpkgs=. -p ffmpeg`, ffmpeg builds & runs fine 😕
