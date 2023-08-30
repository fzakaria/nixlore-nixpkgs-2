From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pipewire-pulse: can't load a pulseaudio module
Date: Wed, 30 Aug 2023 04:08:21 +0000
Message-ID: <252260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252260
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I can't load at all a custom built pulseaudio module to a pipewire-pulse server in a NixOS test.

I am mostly looking for a troubleshoot path. I have a pretty shallow knowledge about this stuff.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to load a pulseaudio module into pipewire-puse using pactl
2. Realise that there is no option or something related to search paths to workaround

### Expected behavior
A way to add a custom pulseaudio module to some kind of search path then able to `pactl load-module` it.

### Screenshots
Relevant section in the NixOS test logs:
```
client # [   23.321148] wireplumber[1076]: RTKit error: org.freedesktop.DBus.Error.ServiceUnknown
client # [   23.323281] wireplumber[1076]: RTKit does not give us RTTimeUSecMax, using -1
client # [   23.344258] xrdp-sesman[1087]: Failure: No such entity
client # [   23.352406] xrdp-sesman[1067]: ? Can't load pulseaudio xrdp-sink
client # [   23.369724] xrdp-chansrv[1066]: [INFO ] sound_process_output_format:
client # [   23.373980] xrdp-chansrv[1066]: [INFO ]       wFormatNo       0
client # [   23.375868] xrdp-chansrv[1066]: [INFO ]       wFormatTag      WAVE_FORMAT_PCM
client # [   23.377956] xrdp-chansrv[1066]: [INFO ]       nChannels       2
client # [   23.383316] xrdp-chansrv[1066]: [INFO ]       nSamplesPerSec  44100
client # [   23.385645] xrdp-chansrv[1066]: [INFO ]       nAvgBytesPerSec 176400
client # [   23.389068] xrdp-chansrv[1066]: [INFO ]       nBlockAlign     4
client # [   23.391592] xrdp-chansrv[1066]: [INFO ]       wBitsPerSample  16
client # [   23.396210] xrdp-chansrv[1066]: [INFO ]       cbSize          0
client # [   23.399396] xrdp-chansrv[1066]: [INFO ] sound_process_output_format:
client # [   23.401068] xrdp-chansrv[1066]: [INFO ]       wFormatNo       1
client # [   23.405834] xrdp-chansrv[1066]: [INFO ]       wFormatTag      WAVE_FORMAT_PCM
client # [   23.410231] xrdp-chansrv[1066]: [INFO ]       nChannels       2
client # [   23.411796] xrdp-sesman[1088]: Failure: No such entity
client # [   23.412881] xrdp-chansrv[1066]: [INFO ]       nSamplesPerSec  22050
client # [   23.414157] xrdp-chansrv[1066]: [INFO ]       nAvgBytesPerSec 88200
client # [   23.415397] xrdp-chansrv[1066]: [INFO ]       nBlockAlign     4
client # [   23.416459] xrdp-chansrv[1066]: [INFO ]       wBitsPerSample  16
client # [   23.417953] xrdp-chansrv[1066]: [INFO ]       cbSize          0
client # [   23.419511] xrdp-chansrv[1066]: [INFO ] sound_process_training: round trip time 3
client # [   23.421796] xrdp-sesman[1067]: ? Can't load pulseaudio xrdp-source
client # [   23.487803] xrdp-sesman[1058]: rdpRRGetInfo:
```
### Additional context

All the context about what I am trying to do is in https://github.com/NixOS/nixpkgs/pull/247256

### Notify maintainers
@K900 @Kranzes

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252260
