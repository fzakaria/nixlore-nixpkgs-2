From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] nvimpager: init at 0.9
Date: Wed, 16 Dec 2020 20:00:45 +0000
Message-ID: <107057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107057
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Make the software I develop available in nixpkgs.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)\
  **I deactivated the tests because they currently fail (see below)**
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] ~Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))~\
 **I think this is not aplicable.**
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`\
 **there should be none**
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)\
 **returns `/nix/store/xnppbc4gmhf2s6v8s1zyibxx305431x5-nvimpager-0.9	  420365568`,no idea what to make of that. Probably not applicable for new derivations**
- [x] Ensured that relevant documentation is up to date \
  **no docs in nixpkgs are needed**
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I answered this list to the best of my understanding, be warned that this is my first contribution to nixpkgs!

Currently the upstream tests are not run because they need `/dev/tty`  and we where unable to fix that in https://discourse.nixos.org/t/dev-tty-not-available-in-checkphase-when-writing-my-first-derivation/10492 . If anyone knows how to fix that I would be happy to run the upstream tests by default.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107057
base-commit: f4c0984706c2d18804498cf9bfbe9e5624f50ac8
