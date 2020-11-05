From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hdr-plus: init at 2020-10-29
Date: Thu, 05 Nov 2020 12:34:13 +0000
Message-ID: <102922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102922
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`hdr-plus` is a burst photography pipeline implementation based on Google's HDR+ pipeline. More details can be found [here](https://www.timothybrooks.com/tech/hdr-plus/). I'm packaging this for the Megapixels app (#98479) which [greatly benefits](https://blog.brixit.nl/pinephone-camera-pt4/#hdr-and-stacking) from using the `stack_frames` binary provided by this project.

The included patch is required for building against Halide 10.0.0, it's a squashed version of my upstream PR https://github.com/timothybrooks/hdr-plus/pull/70.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/102922
base-commit: d3caeb62f5dcaa02ad4bac6740cf0ebc2614ffbf
