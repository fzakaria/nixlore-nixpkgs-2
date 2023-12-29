From: "GHOSCHT" <GHOSCHT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ALVR
Date: Fri, 29 Dec 2023 10:38:02 +0000
Message-ID: <238102.c1871936730@nixpkgs.nixlore.dev>
In-Reply-To: <238102@nixpkgs.nixlore.dev>
References: <238102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238102#issuecomment-1871936730
X-GitHub-Login: GHOSCHT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Streaming with NVENC works really good for me, but sadly I'm really struggling with audio setup. It would be nice to know @NovaViper if you or anyone else had any similar problems, since my [nix-config](https://git.ghoscht.com/ghoscht/nix-config) is really similar to yours (Misterio77 configs). The ALVR setup is also based on your examples. ALVR is running with its stock config file.

ALVR somehow cannot connect to the pipewire backend, which means no pipewire node appears which I can route audio to.
I tried both ALSA and JACK backends, with the pipewire ALSA and JACK plugins for pipewire enabled ([pipewire.nix](https://git.ghoscht.com/ghoscht/nix-config/src/branch/main/hosts/common/optional/desktop/pipewire.nix))

When setting the audio device to "pipewire" in ALSA mode, which according to the wiki is recommended I get the following error when a client tries to connect:
`Handshake error for 8576.client.alvr: Cannot find audio device which name contains "pipewire"`
Which is really weird, since I can successfully play audio via the "pipewire" ALSA device using `speaker-test -D pipewire` from `pkgs.alsa-utils`. Using that test command a new node in qtpwgraph appears, so I assume that the underlying pipewire setup works.

What's also strange is, that I am able to select the "default" ALSA audio device with no errors. While I can hear test sounds using `speaker-test -D default` and see speaker-test create a new pipewire node, ALVR simply doesn't do that.

A similar error appears when I choose the JACK backend, with "cpal_client_out" and "cpal_client_in":
`Handshake error for 8576.client.alvr: Cannot find audio device which name contains "cpal_client_out"`

I can however access existing ALSA devices, which is how I was able to stream my desktop mic to my Quest 2 by selecting its ALSA device name. So streaming itself works fine.

When running alvr from the console I can see the following warnings, but I don't know if that's normal:

```
ALSA lib pcm_route.c:877:(find_matching_chmap) Found no matching channel map
ALSA lib pcm_route.c:877:(find_matching_chmap) Found no matching channel map
ALSA lib pcm_route.c:877:(find_matching_chmap) Found no matching channel map
ALSA lib pcm_dmix.c:999:(snd_pcm_dmix_open) unable to open slave
ALSA lib pcm_dsnoop.c:566:(snd_pcm_dsnoop_open) unable to open slave
ALSA lib pcm_route.c:877:(find_matching_chmap) Found no matching channel map
ALSA lib pcm_route.c:877:(find_matching_chmap) Found no matching channel map
ALSA lib pcm_route.c:877:(find_matching_chmap) Found no matching channel map
ALSA lib pcm_route.c:877:(find_matching_chmap) Found no matching channel map
ALSA lib pcm_route.c:877:(find_matching_chmap) Found no matching channel map
ALSA lib pcm_route.c:877:(find_matching_chmap) Found no matching channel map
ALSA lib pcm_dmix.c:999:(snd_pcm_dmix_open) unable to open slave
ALSA lib pcm_dsnoop.c:566:(snd_pcm_dsnoop_open) unable to open slave
```

These are the ALSA audio devices using `aplay -L`:
```
null
    Discard all samples (playback) or generate zero samples (capture)
pipewire
    PipeWire Sound Server
default
    Default ALSA Output (currently PipeWire Media Server)
```

NixOS system info:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.68, NixOS, 23.11 (Tapir), 23.11.20231220.d65bcea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/lnbafzxw52r0w55hwbcrsdkvk5fymv3l-source`
```
