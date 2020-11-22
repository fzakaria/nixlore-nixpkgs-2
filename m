From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pipewire: 0.3.15 -> 0.3.16
Date: Sun, 22 Nov 2020 03:06:57 +0000
Message-ID: <104553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104553
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/09d373f094f0e6797aef3d97cde2c0167dccc986

Follow-up on #104504. Feel free to open a replacement PR if someone ends up finishing work on this while I'm asleep. (@primeos)

Not sure if we want to deal with coexistence actual pulseaudio and pipewire.pulse-server in the nixos module at all, feel free to remove that bit if the consensus is no.

Bluetooth would be nice to have a setting for since it is off by default due to conflicts with pulseaudio, but that can be done separately if it takes too much time to figure out now. I'm not familiar with modifying applications' config files from within nix.

###### Motivation for this change

Upstream update that should fix a lot of the current pulseaudio woes by throwing out the libpulseaudio shim and instead providing a module that acts as a fake pulseaudio server.

###### Things done

* [ ] Tested using sandboxing (nix.useSandbox on NixOS, or option sandbox in nix.conf on non-NixOS linux)
* Built on platform(s)
  * [x] NixOS
  * [ ] macOS
  * [ ] other Linux distributions

* [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside nixos/tests)
* [ ] Tested compilation of all pkgs that depend on this change using nix-shell -p nixpkgs-review --run "nixpkgs-review wip"
* [ ] Tested execution of all binary files (usually in ./result/bin/)
* [ ] Determined the impact on package closure size (by running nix path-info -S before and after)
* [ ] Ensured that relevant documentation is up to date
* [x] Fits CONTRIBUTING.md.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104553
base-commit: dc79251bd4126d7c3d4ecded7cb58b6e1f4db40d
