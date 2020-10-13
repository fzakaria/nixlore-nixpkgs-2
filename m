From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tdesktop: 2.3.0 -> 2.4.3 and enable webrtc
Date: Tue, 13 Oct 2020 21:37:59 +0000
Message-ID: <100450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100450
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Bump version.

According to https://github.com/telegramdesktop/tdesktop/issues/8483#issuecomment-702803741, webrtc is now a require dependency, and a special fork [tg_owt](https://github.com/desktop-app/tg_owt) is used.
So this PR also packaged `tg_owt` and enabled webrtc.

Fix #98994. Video calls work for me ~~but there's no sound~~. Audio also works.
 @mkg20001 for more test.

There's another attempt #100062 to package (official?) `libwebrtc`. It is how Arch package tdesktop but seems to be quite complicated, and it also need to patch tdesktop.
Well, I think the `tg_owt` fork may be more suitable here like we already use bundled `rlottie` and `libtgvoip`, but we can also change it later when `libwebrtc` is in nixpkgs.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  - 637.5M -> 653.5M
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @primeos @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/100450
base-commit: b199005979cafd9d279a6ca034fc36ffc038a31f
