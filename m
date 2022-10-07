From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 28.0.3 (additional to 27.x)
Date: Fri, 07 Oct 2022 21:01:51 +0000
Message-ID: <194578.c1272083945@nixpkgs.nixlore.dev>
In-Reply-To: <194578@nixpkgs.nixlore.dev>
References: <194578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194578#issuecomment-1272083945
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good call. This addition got me running unwrapped on wayland: https://github.com/miangraham/nixpkgs/commit/e36a42b0c8fe327c0a722eb6135b2c8c66e2a635

```console
.cache/nixpkgs-review/rev-e36a42b0c8fe327c0a722eb6135b2c8c66e2a635 via ❄️  impure (review-shell)
$ obs --verbose
...
info: Platform: Wayland
info: Qt Version: 6.4.0 (runtime), 6.4.0 (compiled)
info: OBS 28.0.3 (linux)
...
info:   Loaded Modules:
info:     vlc-video.so
info:     text-freetype2.so
info:     rtmp-services.so
info:     obs-x264.so
info:     obs-websocket.so
info:     obs-vst.so
info:     obs-transitions.so
info:     obs-outputs.so
info:     obs-filters.so
info:     obs-ffmpeg.so
info:     obs-browser.so
info:     linux-v4l2.so
info:     linux-pulseaudio.so
info:     linux-pipewire.so
info:     linux-capture.so
info:     linux-alsa.so
info:     image-source.so
info:     frontend-tools.so
info:     decklink-output-ui.so
info:     decklink-captions.so
info: ---------------------------------
info: ==== Startup complete ===============================================
...
info: =================================================
info: Number of memory leaks: 0
```

Lots of plugin build breakage as expected, but otherwise looks much better than I would have guessed this early.

Assuming the above works out, it should be safe to revert the changes to wrapper.nix and nuke obs-websocket.nix.

I did a quick test recording and the only immediate breakage I see with my setup is audio failing due to linux-jack not being included by default anymore in v28. Which is on me to override or work around.
```
-- OBS:  DISABLED   linux-jack
```
Note for my future self or anyone else needing it: You can turn it back on with cmake flag `-DENABLE_JACK=ON`.
