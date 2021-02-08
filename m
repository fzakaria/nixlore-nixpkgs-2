From: "plietar" <plietar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add support for cross compiling to ESP MCUs
Date: Mon, 08 Feb 2021 13:59:03 +0000
Message-ID: <112401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112401
X-GitHub-Login: plietar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Provide a toolchain for Espressif's Xtensa-based MCUs. This uses Espressif's
GCC/binutils/newlib forks, as well as applies a variant specific overlay.

The toolchain can be used both with the ESP-IDF sdk or "bare-metal" (eg. using https://github.com/taktoa/esp32-baremetal).

This is a rebased / slightly improved version of #96131.

While the PR should support the esp32, esp32s2 and esp8266, I only have the first one to try. I should be able to get my hands on an esp8266 this week to have a try at it. It could also support the newly announced esp32s3, but since there are no publicly available boards yet I've omitted it for `lib/systems` for now.

There are still a couple of issues / potential changes to be made.
- I used a `isXtensa` predicate in a bunch of places. This isn't very accurate, since there could be some non-esp xtensa chips. A `isEspressif` predicate wouldn't work either since espressif has some RISC-V cores too. `isXtensa && isEspressif` is a bit verbose. I'm inclined to keep using `isXtensa` until another xtensa chip comes along and/or support for a RISC-V ESP core is added (for instance, I think the newlib package would be shared).
- The way the overlay package is downloaded and distributed is probably bad. I don't know what the best practice is for this.
- I've copied the gcc flags and newlib configuration flags from [Espressif's crosstool-ng config](https://github.com/espressif/crosstool-NG/blob/esp-1.23.x/samples/xtensa-esp32-elf/crosstool.config).
  - `-mlongcall` is required otherwise I get linker errors on anything non-trivial.
  - `--enable-newlib-long-time_t` (ie. 32bit time_t) is required by the default ESP-IDF configuration, but there's a flag in the IDF to use if the toolchain uses 64bit time_t.
  - The rest, I think, are strictly a matter of preference and space/time tradeoff.
- (Off-topic) `or1k` and `vc4` have their own newlib package definitions that could be merged with the default `development/misc/newlib` one. I'd originally done this, but decided to leave it for another time to keep this PR on-topic.
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112401
base-commit: efd385f2d5e7ebdcf489509e78ddc7b9b60d70a4
