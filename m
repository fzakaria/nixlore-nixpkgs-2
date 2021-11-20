From: "diefans" <diefans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio seems to be disabled by default in Tor Browser
Date: Sat, 20 Nov 2021 22:31:12 +0000
Message-ID: <93316.c974720744@nixpkgs.nixlore.dev>
In-Reply-To: <93316@nixpkgs.nixlore.dev>
References: <93316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93316#issuecomment-974720744
X-GitHub-Login: diefans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the following override:
```
self: super: rec {
  tor-browser-pulse = super.tor-browser-bundle-bin.overrideAttrs (oldAttrs: rec {
    version = "10.5.10";
    lang = "en-US";
    src = super.fetchurl {
      url = "https://dist.torproject.org/torbrowser/${version}/tor-browser-linux64-${version}_${lang}.tar.xz";
      sha256 = "0mvclh2f2lqj5kf98p0xdbaa6wxshwb8dkcna5sl561cw8nnayc2";
    };

    mediaSupport = true;
    pulseaudioSupport = true;
  });
}
```
So tor-browser reports back the new version: 10.5.10 but I get the following error when playing a video - so audio does still not work:
 ```
1637446638.991 [apulse 1586843] Z pa_context_set_subscribe_callback c=0x7f0c727e1ac0, cb=0x7f0c86e2f570, userdata=0x7f0c70a454c0
1637446638.991 [apulse 1586843] Z pa_context_subscribe c=0x7f0c727e1ac0, m=0x0080, cb=0x7f0c86e30320, userdata=0x7f0c70a454c0
1637446638.991 [apulse 1586843] Z pa_context_errno c=0x7f0c727e1ac0
ALSA lib pcm_dmix.c:1075:(snd_pcm_dmix_open) unable to open slave
[apulse] [error] do_connect_pcm: can't open playback device "plug:dmix". Error code -2 (No such file or directory)
[apulse] [error] do_connect_pcm: failed to open ALSA device. Apulse does no resampling or format conversion, leaving that task to ALSA plugins. Ensure that selected device is capable of playing a particular sample format at a particular rate. They have to be supported by either hardware directly, or by "plug" and "dmix" ALSA plugins which will perform required conversions on
CPU.
[Child 1587025, MediaDecoderStateMachine #1] WARNING: 7fef023bba50 OpenCubeb() failed to init cubeb: file /var/tmp/build/firefox-9afd1f802d08/dom/media/AudioStream.cpp, line 331
[Child 1587025, MediaDecoderStateMachine #1] WARNING: Decoder=7fef06caa400 [OnMediaSinkAudioError]: file /var/tmp/build/firefox-9afd1f802d08/dom/media/MediaDecoderStateMachine.cpp, line 3891
```
