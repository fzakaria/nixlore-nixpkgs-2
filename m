From: "nglen" <nglen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Tue, 04 Aug 2020 23:41:16 +0000
Message-ID: <93725.c668882386@nixpkgs.nixlore.dev>
In-Reply-To: <93725@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#issuecomment-668882386
X-GitHub-Login: nglen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ashkitten

> can you give more info for how to test this? i was not able to get any kind of audio output with any of `aplay`, `paplay`, or `jack_simple_session` with this. `qjackctl` saw a jack server running, but `jack_simple_session` was not able to connect to it and neither was `cadence`. `pavucontrol` listed a number of devices in the "configuration" tab, but the only setting for any of them was "off".

I tested with the following among others:
- `mpv --ao=alsa <filename>`
- `mpv --ao=pulse <filename>`
- Chromium (PulseAudio, disable or set `LD_LIBRARY_PATH=""` to test ALSA)
- Firefox (PulseAudio and ALSA through `apulse`)
- `jack_simple_client` (JACK2)
- `alsamixer` (You may have to switch sound cards)
- `amixer` (You may have to manually specify your card with `-c`)
- `pavucontrol` (It doesn't show JACK programs only ALSA and PulseAudio)
- `ncpamixer` (same things as above)
- `qjackctl` (It shows everything but only names JACK programs)

I will say that the PulseAudio library in particular still has some unimplemented functions and weird oddities but this is on the PipeWire side. Be careful with `aplay` and `paplay` as I believe that they only support raw audio streams and I never could get to test them.
