From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-remote-desktop incompletely enables PipeWire, breaks audio and video playback
Date: Wed, 09 Mar 2022 00:42:54 +0000
Message-ID: <163399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163399
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The option `services.gnome-remote-desktop.enable = true` (enabled by default on GNOME) causes PipeWire to be enabled incompletely (https://github.com/NixOS/nixpkgs/blob/062a0c5437b68f950b081bbfc8a699d57a4ee026/nixos/modules/services/desktops/gnome/gnome-remote-desktop.nix#L28), i.e. without enabling ALSA/PulseAudio/Jack support. Since the switch to WirePlumber, this breaks all audio and video playback on some systems (see #163066).

As far as I can tell, the best option would be to disable gnome-remote-desktop by default, remove the `services.pipewire.enable = true` declaration from it, and add an assertion to let the user know that PipeWire must be enabled for gnome-remote-desktop to work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163399
