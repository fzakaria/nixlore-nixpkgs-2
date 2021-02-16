From: "iAmMrinal0" <iAmMrinal0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] authy: init at 1.8.3
Date: Tue, 16 Feb 2021 13:42:25 +0000
Message-ID: <113307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113307
X-GitHub-Login: iAmMrinal0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Package [Authy](https://snapcraft.io/authy). Closes #112697

This is my first init package. I'd like some feedback on how things can be simplified. Adding a few things that I personally had difficulty with and/or learnt through the process:
* I started off with having the `buildInputs` in the `let` block due to which `autoPatchelfHook` could not find the required libraries.
* Found out from  [Nixos Wiki](https://nixos.wiki/wiki/Packaging/Binaries) that I needn't `patchelf` manually and `autoPatchelfHook` will take care of finding the required libraries based on `buildInputs`.
* Instead of running the `authy` binary, we could run the electron app directly. So wrapped the app with `electron`
* The existing derivation for `spotify` helped as a reference for `snap` apps and am glad that it had good comments around it.

I had support from quite a few helpful people over at the NixOS Discord which made this a bit easier as they also debugged it to help out in getting this sorted.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113307
base-commit: 2bb5ff0da2fc8a37ffb81ffe99b8552bbe5abf83
