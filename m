From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [nixos-22.11] pulseaudio bluetooth broken: Could not create aptX capsfilter element
Date: Thu, 01 Dec 2022 13:08:29 +0000
Message-ID: <203919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203919
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I can't use my bluetooth headsets with  pulseaudio in nixos-22.11 -- there's no audio.

Normally, like on nixos-22.05, the OS auto-selects bluetooth audio devices for sound output and it mostly just works. But on nixos-22.11 it tries to connect, but then fails and I see this in the log:
```
Dec 01 13:45:34 bf-laptop pulseaudio[4156]: Could not create aptX capsfilter element
Dec 01 13:45:34 bf-laptop pulseaudio[4156]: aptX initialisation failed
Dec 01 13:45:34 bf-laptop wireplumber[4690]: Properties changed in unknown transport /org/bluez/hci0/dev_<REDACTED_BT_MAC_ADDR>/sep3/fd0
Dec 01 13:45:34 bf-laptop wireplumber[4690]: Properties changed in unknown transport /org/bluez/hci0/dev_<REDACTED_BT_MAC_ADDR>/sep3/fd0
```
(I included the `wireplumber` output too, because I figured it could be relevant -- is NixOS 22.11 using a *mix* of pipewire and pulseaudio stack?)

In `pavucontrol`, I can go to "Configuration" and try to select a profile for the headset.  If I select the `A2DP` one it quickly goes back to `Off`, and another `Could not create aptX capsfilter element` is shown in the log. Selecting the `HFP` profile works (poor sound quality).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have working bluetooth headsets in NixOS 22.05
2. Upgrade to NixOS 22.11
3. Try to use headsets -- no audio and `Could not create aptX capsfilter element` in the log.

### Expected behavior
I expect pulseaudio to keep working, as the NixOS module for the GNOME desktop pulls it in by default.

### Additional context
Possible workarounds:
* Use the HFP profile instead (poor audio quality).
* Switch to pipewire.

### Notify maintainers
@NixOS/gnome @lovek323

---
GitHub: https://github.com/NixOS/nixpkgs/issues/203919
