From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nheko: build with VoIP support
Date: Sat, 23 Jan 2021 13:37:46 +0000
Message-ID: <110595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110595
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Making calls (and fix the embedded media player).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

**notes:**

1. The media player works but I still can't get calls to work. In particular is not finding any microphone.
I tested with both alsa and pulseaudio on NixOS to no avail. On the other hand, the webcam is working.

2. For a brief moment, after having switched to pulseaudio, it could detect the microphone and I managed to start a call, but nheko crashed as soon as I pressed the bottom green bar.

3. It seems the problem with the audio sources detection can be traced to the gstreamer monitor: running this
  
    nix-shell --pure -p gst_all_1.gst-plugins-base --run 'gst-device-monitor-1.0'

fails with `Failed to start device monitor!`. I would be good if someone else were to confirm this or put the blame on my setup. In theory it should just work and list all the audio and video sources.

cc: @pstn

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110595
base-commit: be1dbde1e17f1cd45ae5b57709be88bdf07b3f1b
