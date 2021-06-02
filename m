From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pipewire: 0.3.27 -> 0.3.30
Date: Wed, 02 Jun 2021 00:43:39 +0000
Message-ID: <125311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125311
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://gitlab.freedesktop.org/pipewire/pipewire/-/releases/0.3.30
* Fixes to Ardour compatibility and notification sounds

https://gitlab.freedesktop.org/pipewire/pipewire/-/releases/0.3.29
* Latency reporting
* Webrtc echo cancel module

https://gitlab.freedesktop.org/pipewire/pipewire/-/releases/0.3.28
* Freewheeling support in the JACK emulation so exporting projects from Ardour works
* Network sinks and sources (pulseaudio-compatible) including discovery via avahi
* filter-chain module for a convenient way to drop in LADSPA plugins (and some others) to your audio graph

Sadly this isn't usable yet: pipewire now installs the default config in `/usr/share/pipewire` now, and adjusting for that seems to have introduced some circular dependencies between `$out` and `$lib` that I haven't been able to pinpoint nor figure out how to avoid.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/125311
base-commit: 135ba31fa74c8f40bee9807e076c7b889c094c7c
