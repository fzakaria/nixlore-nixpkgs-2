From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: 3.6.2 -> 4.0.1
Date: Sun, 22 Jan 2023 02:28:35 +0000
Message-ID: <206559.c1399388181@nixpkgs.nixlore.dev>
In-Reply-To: <206559@nixpkgs.nixlore.dev>
References: <206559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206559#issuecomment-1399388181
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More info - adding `pipewire.lib` specifically helps resolve the loading. It does not fix the sound output, but it may be related to otherlog lines:
```
13:24:44.853 | ERROR | main_thread | MuseSamplerLibHandler | MuseSamplerLibHandler: Unable to open MuseSampler library, path: libMuseSamplerCoreLib.so
13:24:44.853 | ERROR | main_thread | MuseSamplerResolver | checkLibrary: Incompatible MuseSampler library; ignoring
...
13:25:30.480 | INFO  | 140536849602112 | FluidSynth | addSoundFonts: success load soundfont: /nix/store/jn7v054rnxp8lx1rp0h3cim5k6z5scp4-musescore-4.0.1/share/mscore-4.0/sound/MS Basic.sf3
13:25:30.481 | INFO  | 140536849602112 | FluidSynth | addSoundFonts: success load soundfont: /nix/store/jn7v054rnxp8lx1rp0h3cim5k6z5scp4-musescore-4.0.1/share/mscore-4.0/sound/MS Basic.sf3
13:25:30.481 | DEBUG | 140536849602112 | FluidSynth | init: Selected preset 'Nylon String Guitar' on channel 0
13:25:30.518 | ERROR | 140536849602112 | SynthResolver | resolveSynth: invalid audio source params for trackId: 1
13:25:30.523 | DEBUG | 140536849602112 | FluidSynth | init: synth inited
```
(checking if that library is actually built / matters outside nix environment. Apparently libMuseSamplerCoreLib is a red herring. It's okay of muse hub and shouldn't matter for playback. Back to debugging)
