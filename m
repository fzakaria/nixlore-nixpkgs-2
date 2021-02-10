From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gstreamer: Enable sctp plugin
Date: Wed, 10 Feb 2021 08:14:55 +0000
Message-ID: <112626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112626
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GStreamer (gst-plugins-bad) now directly vendors libusrsctp so no external dependency is
needed. As of 1.18 this just works if `-Dsctp=disabled` is removed.

See: https://gitlab.freedesktop.org/gstreamer/gst-plugins-bad/-/blob/7cb583bb/NEWS#L1738

###### Motivation for this change

gst-plugins-bad was building with `-Dsctp=disabled` because libusrsctp wasn't included in nixpkgs. Since the plugin was disabled, gst-plugins-bad has switched to directly vendoring their own libusrsctp. The external library is now optional but not required and the sctp plugin builds without it.

###### Things done

Warning: First time contributor. Shout if I'm missing obvious stuff that needs doing.

I've tested this in my own NixOS environment (useSandbox = default) and verified that it builds, the SCTP plugin is properly registered, and it works at runtime with GST's samples (WebRTC stuff in my case).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/112626
base-commit: e5d4513a5166f0dfd57ca0737b7d15e649d6d47d
