From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] pulseaudio: add hsphfpd support
Date: Mon, 09 Nov 2020 18:38:52 +0000
Message-ID: <103225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103225
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

HFP is a bluetooth protocol used for headsets with microphones.  This PR packages an [in-progress](https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/merge_requests/288) patch to pulseaudio that supports HFP using the new hsphfpd daemon.

Warning: missing codec support is a big pain point for now.  You get microphone support, but only at 8kHz because the mSBC codec is not implemented yet.  And `pulseaudio-modules-bt` doesn't work, so there's no AAC/etc. support.

To enable:
```nix
{
hardware.pulseaudio.package = pkgs.pulseaudio-hsphfpd;
hardware.bluetooth.hsphfpd.enable = true;
}
```
This is a reworked version of #101787.  Thanks to @eadwu for doing all the work! cc @jtojnar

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
GitHub: https://github.com/NixOS/nixpkgs/pull/103225
base-commit: e50eb89d529e1c6da1075b904ba9507bc0878351
