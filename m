From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] jack-example-tools: init at 4
Date: Fri, 14 Jul 2023 02:41:10 +0000
Message-ID: <243378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243378
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Since jack [version 1.9.22](https://github.com/jackaudio/jack2/releases/tag/v1.9.22) (nixpkgs PR #245492), most of the CLI tools have been moved out of the main codebase into a separate repo [jack-example-tools](https://github.com/jackaudio/jack-example-tools).

This PR adds a new nixpkgs package for those tools.

cc: @cillianderoiste

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`.
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`). I have tested functionality of these programs under pipewire:
   - `jack_lsp`
   - `jack_connect`
   - `jack_transport`
   - `jack_evmon`
   - `alsa_out -v -d sysdefault:CARD=Ga`
   - `alsa_in -c 1 -v -d sysdefault:CARD=Ga`
   - `jack_iodelay`
   - `jack_metro` - doesn't seem to make any sound.
   - `jack_midiseq Sequencer 24000 0 60 8000 12000 63 8000`
   - `jack_midi_dump`
- [x] [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md): Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

I haven't tried building this new package on darwin, but it should hopefully work because packages such as `alsa-lib` are filtered out of `buildInputs`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/243378
base-commit: 12f21439d54693eb07647b27ba05c9e2163ab2b4
