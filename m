From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] zoom-us: unset Qt env variables to fix dialog boxes
Date: Sun, 14 Mar 2021 22:11:14 +0000
Message-ID: <116355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116355
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Zoom wouldn't show the "Participants" dialog box when used in a plasma environment; precisely, the dialog box failed to show its content.  The problem doesn't exist in other environments like Gnome or Xfce.  Experiments have shown that clearing the environment variable `QML2_IMPORT_PATH` before calling Zoom fixes the issue.

I suspect the reason to be as follows: While the zoom build recipe is called with `libsForQt5xx.callPackage`, putting `qttools.dev` in zoom's `PATH` is the only connection to nixpkgs' Qt ecosystem.  Zoom brings its own Qt libraries.  Hence it seems to be a good idea to shield zoom from access to nixpkgs' Qt files to avoid problems from version mismatch or similar troubles.  So the commit at hand expands zoom's wrapper script to clear the Qt-related enviornemt variables `QML2_IMPORT_PATH` and `QT_PLUGIN_PATH`.

Original issue report, with some discussion: https://github.com/NixOS/nixpkgs/issues/107495#issuecomment-764538071

Notify maintainers: @danbst @tadfisher @doronbehar
Notify reporter: @miniBill

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

More:

- [x] Tested meeting with video on current nixos-unstable channel, in Xfce and in Plasma (inside VirtualBox): participants lists shows up correctly
- [x] Tested meeting with video and audio on NixOS 20.09, in Xfce and in Plasma (Zoom package build with all dependencies from nixos-unstable, surrounding system NixOS 20.09): participants lists shows up correctly

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116355
base-commit: cd2c0b501ea106d567d102dff9c59067bb34a2ee
