From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mpv: Move all wrappings to a single wrapper Nix function
Date: Fri, 22 May 2020 18:14:34 +0000
Message-ID: <88620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88620
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

In https://github.com/NixOS/nixpkgs/pull/88136 I concluded that mpv's wrapping was done purely - both the "unwrapped" build had done some wrappings to the two executables in `$out/bin/`, while we already had an external wrapper derivation called `mpv-with-scripts`. This was bad because:

1) Users of `mpv-with-scripts` had their executable wrapped twice.
2) disabling `youtubeSupport` caused mpv to be wrapped twice while it was a mere change of including `youtube-dl` in the wrapper's `$PATH` or not.
3) If you'd want `youtubeSupport` enabled, but say you had an override for an updated `youtube-dl`, it was impossible to make mpv use your youtube-dl without recompiling it.

###### Things done

This PR is a rewrite of what was called `mpv-with-scripts` - it's now called `wrapMpv` (inspired by Neovim's `wrapNeovim` Nix function) and it's possible with it to satisfy both "_deterministics_" which want _everything_ to be configured exactly as they want via Nix while it enables everyone to tweak what's possible via an external wrapper which doesn't trigger a rebuild of mpv.

I tested `wrapMpv` with:

- [x] `mpv-unwrapped` was compiled with and without `vapoursynthSupport` enabled - checked that the wrapper got the same environment but:
  - [ ] I haven't tested functionality of this feature.
- [x] A certain script - checked that the necessary flags are added to the wrapper and also tested that the script works.
- [x] Tested that `youtubeSupport` works (of course it works as the exectuable has the same environment).

Besides that, as always:

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @pstch @AndersonTorres @jtojnar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88620
base-commit: fcea6915102e889997c1557f1773156214feaaef
