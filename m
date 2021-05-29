From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] yara: 4.0.5 -> 4.1.1
Date: Sat, 29 May 2021 20:12:46 +0000
Message-ID: <124892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124892
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
When putting #124885 together I noticed the release notes of 4.1.1 mentioned it fixing _another_ buffer overrun in the mach-o code. So I fully expect a CVE for that coming through sooner or later. Hence marked "security".

At the same time I added an `enableStatic` mode, mainly because it allows the tests to be enabled easily. I didn't make it the default however, because it doubles the size of the output with little benefit for non-devs. But it does mean people will need to deliberately do a build with it enabled to ensure the tests pass :S

In theory I could do a thing where the static library was _always_ built, but a `postInstall` would delete the static lib from the output. Would probably be quite annoying if static building were broken for some reason.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124892
base-commit: 774fe1878b045411e6bdd0dd90d8581e82b10993
