From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] WIP: build-support.dockerTools: fix `buildTools` not inheriting configs from `fromImage`
Date: Sat, 06 Feb 2021 08:24:49 +0000
Message-ID: <112105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112105
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Having a simple base image in Nix, and then extending upon that would not inherit basic things such as `PATH`, `CMD`, etc.
which made it harder to make a multitude of images.

This tries to fix that! Keep in mind there is one bug and one "maybe fix".

- BUG: If a env is set as `KEY` in a env file, it will be set as `KEY=`, which may or may not be good?
- MAYBE FIX: from my testing, it seems like the image we should look at in `manifest.json` should be the LAST one and not the first one, so all `[0]` is replaced with `[-1]` where it makes sense.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112105
base-commit: 4499343f03a325280a7597c2452150fd79a587e5
