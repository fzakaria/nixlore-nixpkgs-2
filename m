From: "max-niederman" <max-niederman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yquake2: migrate from cmake to gnumake
Date: Mon, 24 Jan 2022 04:24:41 +0000
Message-ID: <156360.r860467981@nixpkgs.nixlore.dev>
In-Reply-To: <156360@nixpkgs.nixlore.dev>
References: <156360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156360#pullrequestreview-860467981
X-GitHub-Login: max-niederman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Code changes look good to me, but trying to run the binary I get the following error:
```

Yamagi Quake II v8.01
=====================
Client build options:
 + cURL HTTP downloads
 + OpenAL audio
 + Systemwide installation
Platform: Linux
Architecture: x86_64
Byte ordering: little endian

No Ogg Vorbis music tracks have been found, so there will be no music.
Using '/home/max/.yq2/baseq2' for writing.
couldn't exec default.cfg
execing yq2.cfg.
couldn't exec config.cfg
couldn't exec autoexec.cfg
Console initialized.

------- sound initialization -------
Loading library: libopenal.so.1
Sys_LoadLibrary failed: libopenal.so.1: cannot open shared object file: No such file or directory
Loading libopenal.so.1 failed! Disabling OpenAL.
ERROR: OpenAL failed to initialize.
Starting SDL audio callback.
SDL audio driver is "alsa".
SDL audio initialized.
Sound sampling rate: 44100
------------------------------------

-------- vid initialization --------
SDL version is: 2.0.14
SDL video driver is "x11".
SDL display modes:
 - Mode  0: 2560x1440@144
 - Mode  1: 2560x1440@120
 - Mode  2: 2560x1440@100
 - Mode  3: 2560x1440@60
 - Mode  4: 1920x1200@60
 - Mode  5: 1920x1080@120
 - Mode  6: 1920x1080@60
 - Mode  7: 1920x1080@50
 - Mode  8: 1680x1050@60
 - Mode  9: 1600x1200@60
 - Mode 10: 1440x900@60
 - Mode 11: 1280x1440@60
 - Mode 12: 1280x1024@75
 - Mode 13: 1280x1024@60
 - Mode 14: 1280x800@60
 - Mode 15: 1280x720@60
 - Mode 16: 1280x720@50
 - Mode 17: 1024x768@120
 - Mode 18: 1024x768@100
 - Mode 19: 1024x768@75
 - Mode 20: 1024x768@70
 - Mode 21: 1024x768@60
 - Mode 22: 832x624@75
 - Mode 23: 800x600@120
 - Mode 24: 800x600@100
 - Mode 25: 800x600@75
 - Mode 26: 800x600@72
 - Mode 27: 800x600@60
 - Mode 28: 800x600@56
 - Mode 29: 720x576@50
 - Mode 30: 720x480@60
 - Mode 31: 720x400@70
 - Mode 32: 640x480@120
 - Mode 33: 640x480@100
 - Mode 34: 640x480@75
 - Mode 35: 640x480@73
 - Mode 36: 640x480@67
 - Mode 37: 640x480@60
------------------------------------

----- refresher initialization -----
Loading library: ref_gl1.so
Byte ordering: little endian

Refresh: Yamagi Quake II OpenGL Refresher
Client: 8.01

Closing SDL audio device...
SDL audio device shut down.
Cmd_RemoveCommand: force_centerview not added
Cmd_RemoveCommand: +mlook not added
Cmd_RemoveCommand: -mlook not added
Shutting down input.
Cmd_RemoveCommand: modellist not added
Cmd_RemoveCommand: screenshot not added
Cmd_RemoveCommand: imagelist not added
Cmd_RemoveCommand: gl_strings not added
recursive shutdown
Error: Couldn't load pics/colormap.pcx
```
This may not be related to the package though.
