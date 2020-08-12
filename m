From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PulseAudio fails to start on nixos-unstable with linuxPackages_latest.
Date: Wed, 12 Aug 2020 08:04:23 +0000
Message-ID: <95243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95243
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
PulseAudio fails to start on the unstable channel on linuxPackages_latest. Playing audio directly via ALSA works, however. This seems to have occurred between commits 2111240b9f7e5704045763fbdc66534609a62a65 and 56de5bed5f1e8af8db7893fb3b456184bf1b63a2. #86168 seems relevant, but it was backported.

**To Reproduce**
Steps to reproduce the behavior:
1. Rebuild on nixos-unstable with linuxPackages_latest
2. Reboot
3. `paplay ~/path/to/file.wav`

**Expected behavior**
Audio

**Screenshots**
This shows up in the systemd journal:
```
Aug 12 08:45:34 girafarig pulseaudio[969]: W: [pulseaudio] alsa-ucm.c: UCM file does not specify 'PlaybackChannels' or 'CaptureChannels'for device HDMI3, assuming stereo duplex.
Aug 12 08:45:34 girafarig pulseaudio[969]: W: [pulseaudio] alsa-ucm.c: UCM file does not specify 'PlaybackChannels' or 'CaptureChannels'for device HDMI2, assuming stereo duplex.
Aug 12 08:45:34 girafarig pulseaudio[969]: W: [pulseaudio] alsa-ucm.c: UCM file does not specify 'PlaybackChannels' or 'CaptureChannels'for device HDMI1, assuming stereo duplex.
Aug 12 08:45:34 girafarig pulseaudio[969]: W: [pulseaudio] alsa-ucm.c: UCM file does not specify 'PlaybackChannels' or 'CaptureChannels'for device Headset, assuming stereo duplex.
Aug 12 08:45:34 girafarig pulseaudio[969]: W: [pulseaudio] alsa-ucm.c: UCM file does not specify 'PlaybackChannels' or 'CaptureChannels'for device Headphones2, assuming stereo duplex.
Aug 12 08:45:34 girafarig pulseaudio[969]: W: [pulseaudio] alsa-ucm.c: UCM file does not specify 'PlaybackChannels' or 'CaptureChannels'for device Mic, assuming stereo duplex.
Aug 12 08:45:34 girafarig pulseaudio[969]: W: [pulseaudio] alsa-ucm.c: UCM file does not specify 'PlaybackChannels' or 'CaptureChannels'for device Speaker, assuming stereo duplex.
Aug 12 08:45:34 girafarig pulseaudio[969]: W: [pulseaudio] alsa-ucm.c: UCM file does not specify 'PlaybackChannels' or 'CaptureChannels'for device Headphones1, assuming stereo duplex.
```

**Additional context**
- Realtek ALC3204

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: nixos/pulseaudio
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95243
