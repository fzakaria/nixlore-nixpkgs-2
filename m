From: "dmanam" <dmanam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/modules/config/pulseaudio: add support for custom ALSA paths and profiles
Date: Wed, 04 Nov 2020 02:01:19 +0000
Message-ID: <102691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102691
X-GitHub-Login: dmanam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is adapted from Jookia's patch [here](https://releases.nixos.org/nix-dev/2015-November/018625.html).

The purpose of these changes is to allow users to change PulseAudio configuration files related to ALSA sound card profiles, which would be stored under `/usr/share` in a FHS distro. This is necessary to, e.g., enable multiple outputs on a sound card at once, and may also be necessary for certain sound cards which are not supported upstream.

It seems plausible that this patch for PulseAudio could be merged upstream, to decrease the maintenance burden eventually.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/102691
base-commit: 372f32f009497c98446530e37f567e0b252108a8
