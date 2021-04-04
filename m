From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/28] libGL: use headers from glvnd
Date: Sun, 04 Apr 2021 16:46:11 +0000
Message-ID: <118479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118479
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently, libGL depends on the dev output of mesa, which in turn depends on the mesa drivers.  This e.g. causes many programs to include all mesa drivers in their closure: #118410

This PR changes the libGL stub to use the GL headers from libglvnd instead, thus removing the mesa build dependency.
See also #44831 and #100712 (this does not completely solve the mesa issue, since some packages still need to depend on mesa directly)

I've quickly built and tested a few packages and could not find any regressions: alacritty, blender, chromium (still references mesa though), mpv (also references mesa)
Suggestions for other packages to test are welcome (i.e., what do you expect to break).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118479
base-commit: 30e6c07310e20607e386aeb44c35bd027ed442ee
