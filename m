From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] gjs, libadwaita, umockdev, ibus and 3 more: fix shebangs and enable strictDeps
Date: Sun, 13 Dec 2026 20:14:06 +0000
Message-ID: <601993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601993
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds bashNonInteractive to buildInputs of gjs (installed tests), umockdev (bin/umockdev-wrapper), ibus (bin/ibus-setup), avahi (the etc/avahi action scripts) and openresolv (resolvconf), because patchShebangs rewrites the shebangs of installed scripts using only host inputs (buildInputs).  Enables strictDeps for libadwaita, bluez and openresolv, and structuredAttrs for umockdev and openresolv; libadwaita and bluez only gain the attribute.  Built on x86_64-linux, aarch64-linux and aarch64-darwin.  Related: #205690.

Packages: gjs, libadwaita, umockdev, ibus, avahi, bluez, openresolv.

Build evidence: tree 478c8314389e plus the diffs of this series, each output compared with the cached build of 478c8314389e (files, references, shebangs), in runner-sandbox run 49025101777 <https://github.com/yzhou216/runner-sandbox/actions/runs/49025101777>.  This branch is on staging 2f96f4c08df8.  Since 478c8314389e, staging changed avahi (inputs of the python output) and ibus (a vala comment); the series hunks apply without conflict.

- x86_64-linux: avahi, avahi-compat, blueman, bluez, gjs, ibus, libadwaita, libgudev, openresolv, ostree, umockdev, upower; not built: gnome-text-editor, gnome-shell, mpd.
- aarch64-linux: avahi, avahi-compat, blueman, bluez, gjs, ibus, libadwaita, libgudev, openresolv, ostree, umockdev, upower; not built: gnome-text-editor, gnome-shell, mpd.
- aarch64-darwin: avahi, avahi-compat, gjs, libadwaita, mpd, openresolv; not available: ostree, umockdev, upower, libgudev, ibus, gnome-shell, bluez, blueman; not built: gnome-text-editor.
- Verdicts: 17 same, 13 intended, 0 ok (rows are attr and system pairs).
- avahi, avahi-compat: etc/avahi/avahi-autoipd.action and avahi-dnsconfd.action shebangs now point at the store bash.
- gjs: the 4 installed-tests shell scripts (installedTests output) now point at the store bash.
- ibus: the sh and bash shebangs in bin, libexec and Xwayland-session.d, installed tests included, now point at the store bash.
- umockdev: bin/umockdev-wrapper shebang now points at the store bash.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601993
base-commit: 2f96f4c08df8b39f8d10b88752c500576f8496cc
