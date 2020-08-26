From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vokosscreenNG: Init at 3.0.5
Date: Wed, 26 Aug 2020 12:21:59 +0000
Message-ID: <96297.c680845707@nixpkgs.nixlore.dev>
In-Reply-To: <96297@nixpkgs.nixlore.dev>
References: <96297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96297#issuecomment-680845707
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing locally, I am getting some issues:
- no áudio device has been detected
- camera is unavailable
- `Qt-PluginsPath` with unexpanded variables: `/build/qtbase-everywhere-src-5.14.2/$(out)/$(qtPluginPrefix)`

```
$ result/bin/vokoscreenNG 
[vokoscreenNG] Version: 3.0.5
[vokoscreenNG] Locale: en_US
[vokoscreenNG] Log from: 2020-08-26 08:51:50
[vokoscreenNG] Country: United States
[vokoscreenNG] Qt: 5.14.2
[vokoscreenNG] GStreamer 1.16.2
[vokoscreenNG] Operating system: NixOS 20.09 (Nightingale)
[vokoscreenNG] CPU Architecture: x86_64
[vokoscreenNG] vokoscreenNG running as: xcb client
[vokoscreenNG] vokoscreenNG running on: x11
[vokoscreenNG] Desktop: none+awesome
[vokoscreenNG] Icon-Theme: breeze
[vokoscreenNG] Styles: (Breeze, kvantum-dark, kvantum, qt5ct-style, Windows, Fusion)
[vokoscreenNG] Qt-PluginsPath:      /build/qtbase-everywhere-src-5.14.2/$(out)/$(qtPluginPrefix)
[vokoscreenNG] Qt-TranslationsPath: /nix/store/mk31d0mxsk4a0aamlfqwrwwg74nj6p5d-qtbase-5.14.2/translations
[vokoscreenNG] Qt-LibraryPath:      /nix/store/mk31d0mxsk4a0aamlfqwrwwg74nj6p5d-qtbase-5.14.2/lib
[vokoscreenNG] Settings: /home/romildo/.config/vokoscreenNG/vokoscreenNG.ini
[vokoscreenNG] Log: /home/romildo/.config/vokoscreenNG/log/2020_08_26_08_51_50.log
[vokoscreenNG] CompositingManager running: false

[vokoscreenNG] Symbols: + available, - not available
[vokoscreenNG] - matroskamux
[vokoscreenNG] - webmmux
[vokoscreenNG] - avimux
[vokoscreenNG] - mp4mux
[vokoscreenNG] - qtmux
[vokoscreenNG] - ximagesrc
[vokoscreenNG] - pulsesrc
[vokoscreenNG] - pipewiresrc
[vokoscreenNG] + queue
[vokoscreenNG] + capsfilter
[vokoscreenNG] - videoconvert
[vokoscreenNG] - videorate
[vokoscreenNG] - audioconvert
[vokoscreenNG] - audiorate
[vokoscreenNG] + filesink
[vokoscreenNG] - videoscale
[vokoscreenNG] - h264parse
[vokoscreenNG] - audiomixer
[vokoscreenNG] - adder

[vokoscreenNG] Name from screen:  eDP-1-1
[vokoscreenNG] Screen available desktop width : 1920
[vokoscreenNG] Screen available desktop height: 1080
[vokoscreenNG] DevicePixelRatio: 1  (Normal displays is 1, Retina display is 2)
[vokoscreenNG] Vertical refresh rate of the screen in Hz: 60.0204
[vokoscreenNG] Screen orientation Qt::LandscapeOrientation
[vokoscreenNG] Color depth of the screen:  24
[vokoscreenNG] Model from screen:  
[vokoscreenNG] Manufactur from screen:  
[vokoscreenNG] SerialNumber from screen:  
[vokoscreenNG] ItemText in Combobox: eDP-1-1 :  1920 x 1080
[vokoscreenNG] ItemData in Combobox: x=0 y=0 with=1920 height=1080

[vokoscreenNG] [Camera] Found: Integrated_Webcam_HD: Integrate /dev/video0
Warning: Error: cannot create camera service, the 'camerabin' plugin is missing for GStreamer 1.16.
Please install the 'bad' GStreamer plugin package. ((null):0, (null))
[vokoscreenNG] Camera service missing error
[vokoscreenNG] Desktop session is a X11 session
```

Probably it needs some gstream plugins as runtime dependencies (added to `buildInputs`).
