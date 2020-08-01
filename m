From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sd-mux-ctrl: init at 2020-02-17
Date: Sat, 01 Aug 2020 07:05:31 +0000
Message-ID: <94416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94416
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This adds [sd-mux-ctrl](https://wiki.tizen.org/SD_MUX#Software) which is a tool for controlling multiple [sd-mux devices](https://wiki.tizen.org/SD_MUX) for automated testing of single board computers: https://wiki.tizen.org/Laboratory

I figured this might be useful to others who are working on single-board computers (for example nixos: https://nixos.wiki/wiki/NixOS_on_ARM/Raspberry_Pi) and require automated testing around these systems.

I have been using `sd-mux-ctrl` with [SDWire](https://wiki.tizen.org/SDWire) hardware. This board is based on [sd-mux devices](https://wiki.tizen.org/SD_MUX) minus any power switch or USB switching. Essentially it enables you to flash the sdcard without having to take the card out of the board. The workflow ends up being something along the lines of:
```
sudo sd-mux-ctrl --device-serial=odroid_u3_1 --ts
... - do the flashing things (dd)
sudo sd-mux-ctrl --device-serial=odroid_u3_1 --dut
```
> ts = test server (i.e. laptop, workstation)
> dut = device under test (i.e. rpi, Odroid, etc.)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94416
base-commit: fd4c43e2a3006eaaf2983150cb73ec2c8a3d2710
