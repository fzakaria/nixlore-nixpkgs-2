From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Giada: not working with pipewire
Date: Tue, 19 Oct 2021 06:35:50 +0000
Message-ID: <142178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142178
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I think that Giada is not working with pipewire. When I start the software, I get an error ```You soundcard is not configured properly. Check the configuration and restart Giada```. Moreover, Giada never appears in the QJackctl Graphe. I tried 3 things:

1. to configure it to use Jack (it uses ALSA by default) in the MIDI tab, but same issue.
2. to configure it to use PulseAudio in the Sound System tab (defaults to "None"), not better. Here are the logs:
```
[init] Giada 0.16.4
[init] Build date: Jan  1 1980
[init] Dependencies:
[init]   FLTK - 1.3.5
[init]   RtAudio - 5.1.0
[init]   RtMidi - 4.0.0
[init]   Libsamplerate
[init]   Libsndfile - libsndfile-1.0.30
[init]   JSON for modern C++ - 3.9.1
[midiMapConf::init] scanning midimaps directory '/home/leo/.giada/midimaps/'...
[midiMapConf::init] unable to scan midimaps directory!
[midiMapConf::read] midimap not specified, nothing to do
[init] MIDI map read failed!
[KA] using system 0x20
[KA] Opening device out=0, in=0, samplerate=44100
[KA] 1 device(s) found
  0) PulseAudio
[KA] rtSystem init error: 
[mixer::init] buffers ready - framesInSeq=88200, framesInBuffer=1024
[KM] using system 0x3
[KM] 2 output MIDI ports found
  0) Midi-Bridge:Midi Through:(playback_0) Midi Through Port-0
  1) Carla:events-in
[KM] 2 input MIDI ports found
  0) Midi-Bridge:Midi Through:(capture_0) Midi Through Port-0
  1) Carla:events-out
```
3. to configure it to use Jack in the Sound System tab (defaults to "None")... Then it is catastrophic, it **segfaults** forever until I remove the `~/.giada` folder:
```
iada
[init] Giada 0.16.4
[init] Build date: Jan  1 1980
[init] Dependencies:
[init]   FLTK - 1.3.5
[init]   RtAudio - 5.1.0
[init]   RtMidi - 4.0.0
[init]   Libsamplerate
[init]   Libsndfile - libsndfile-1.0.30
[init]   JSON for modern C++ - 3.9.1
[midiMapConf::init] scanning midimaps directory '/home/leo/.giada/midimaps/'...
[midiMapConf::init] unable to scan midimaps directory!
[midiMapConf::read] midimap not specified, nothing to do
[init] MIDI map read failed!
[KA] using system 0x1
[KA] Opening device out=0, in=-1, samplerate=44100
[KA] 8 device(s) found
  0) Audio interne Stéréo analogique
  1) Firefox
  2) Carla
  3) Audio interne Stéréo analogique
  4) Audio interne Stéréo analogique Monitor
  5) Audio interne Stéréo analogique
  6) Audio interne Stéréo analogique Monitor
  7) Carla
[KA] JACK in use, samplerate=48000
Segmentation fault (core dumped)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install pipewire on NixOs system-wise
2. Run giada

### Notify maintainers

@petabyteboy

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.48, NixOS, 21.11pre-git (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(me): `"home-manager, local-nixos-unstable-21.11pre304626.8ecc61c91a5, local-nixpkgs-unstable-21.11pre304920.dd98b100651, nixos-20-03-20.03.3328.6d1a044fc9f, nixos-unstable-21.11pre304626.8ecc61c91a5, test"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142178
