From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox{,-bin}: 92.0.1 -> 93.0; 91.1.0esr -> 91.2.0esr; 78.14.0esr -> 78.15.0esr
Date: Mon, 04 Oct 2021 13:01:37 +0000
Message-ID: <140474.c933459668@nixpkgs.nixlore.dev>
In-Reply-To: <140474@nixpkgs.nixlore.dev>
References: <140474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140474#issuecomment-933459668
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64-linux, sway, pipewire

- firefox 93.0 - no audio, webcam works, video playback works, youtube live doesn't, screensharing does not :(
  - retested on my laptop and everything works... this is just my setup being flaky again.
- firefox 91.2.0esr - audio works, webcam works, video playback works, screensharing works
- firefox 78.15.0esr – no audio, webcam works, video playback works, screensharing works

I assume sway is very flaky with most of these things *sigh. When audio didn't work I saw the following:

```

[Child 806670, MediaDecoderStateMachine #1] WARNING: 7fdf9d466c80 OpenCubeb() failed to init cubeb: file /build/firefox-91.2.0/dom/media/AudioStream.cpp:324
[Child 806670, MediaDecoderStateMachine #1] WARNING: Decoder=7fdf9ff98800 [OnMediaSinkAudioError]: file /build/firefox-91.2.0/dom/media/MediaDecoderStateMachine.cpp:3980
```
