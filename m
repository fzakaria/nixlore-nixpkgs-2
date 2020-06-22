From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openlp: init at 2.4.6
Date: Mon, 22 Jun 2020 14:44:12 +0000
Message-ID: <91291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91291
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

free church presentation software

The package is split in two parts: The main python package to build (`lib.nix`) and a wrapper package pulling in configurable runtime dependencies (`default.nix`), so that rebuilds are unnecessary when changing runtime deps/features.

###### Review notes

1. The critical parts to test are: Video playback ([manual](https://manual.openlp.org/mediamanager.html#media)) via the 3 backends (system, webkit, vlc) and presentation support ([manual](https://manual.openlp.org/mediamanager.html#presentations)) via mupdf and libreoffice (uno).
2. All these tests require the package `openlpFull`. In `openlp` they aren't used, as they are optional.
3. When switching the video backend, it is best to restart OpenLP *afterwards* to make sure only the right one is initialized. To switch, select only one backend in *Settings → Configure OpenLP → Players*.

###### Things done

*(na)* means “not applicable”

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] *(na)* Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] *(na)* Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after) \
      package `openlp`: 676.1 MB, package `openlpFull`: 3.0 GB.
- [ ] *(na)* Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Additionally:
- [x] Tested in a pure nix-shell. There, audio does not work, as pulseaudio cannot be connected, but this is also the case using plain vlc.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91291
base-commit: 559754a8aa64181f8de3ec8228b5ac3236c6f684
