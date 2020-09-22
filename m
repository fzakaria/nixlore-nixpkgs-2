From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] megapixels: init at 0.14.0
Date: Tue, 22 Sep 2020 17:23:35 +0000
Message-ID: <98479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98479
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Packaging a well-behaving camera app that can use both of the PinePhone's cameras without any kernel hacks.

  (Big) photo of the working app
![image.jpg](https://cdn.discordapp.com/attachments/519164281518948372/756514517009170442/IMG_20200918_155640.jpg)

Unsure where to put the package. It queries `/proc/device-tree/compatible` to figure out the device & available camera hardware, but configuration files in various locations may be used to override the detection - is that too `os-specific`? I don't know what else is *can* run on. Would `pkgs/applications/video` be better? Support for other devices may follow in the future, the shipped configuration files only describe the various PinePhone models right now.

Reviewers with a PinePhone running NixOS would be highly appreciated if possible! I tested this on the pre-installed postmarketOS distro of my Community Edition 3GB model. Compiles on my desktop, but no configuration to describe a usable camera here so it won't exactly do much.

I'm considering writing a NixOS module to configure `/etc/megapixels.ini` in case the user would like to override the camera settings on a system-level, would that make sense?

cc @samueldr for mobile-nixos, @TilCreator for recently having worked on better PinePhone support

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions (postmarketOS)
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98479
base-commit: 011d0733939fea4f1cc5277bd4ffbf99b1710d6e
