From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] recordly: 1.4.0 -> 2.0.0
Date: Sun, 13 Dec 2026 01:10:13 +0000
Message-ID: <601624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601624
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213011013.svXUPCjYCogaYRJUygNmYtAbl_yrx0KiBvizeJJ2TgM@z>

Changelog: https://github.com/webadderallorg/Recordly/releases/tag/v2.0.0

A major release that needed more than a version bump.

### Changes to the package

- Builds the new Rust helper Recordly uses to record the screen on Wayland (`passthru.portal-cursor`), with the GStreamer plugins it encodes with. Without it, recording is cancelled right away.
- Under the nixpkgs electron, `app.isPackaged` is false and `process.resourcesPath` points into Electron. Patched where 2.0 relies on them, so bundled programs run from `app.asar.unpacked` and wallpapers load.
- Drops the `beforePack` hook: it checks the FFmpeg and whisper.cpp builds upstream ships, which we replace with nixpkgs' versions.
- Gives electron-builder a writable copy of Electron, as it now modifies it in place.
- Adds `stdenv.cc.cc.lib` for the sherpa-onnx speech-recognition prebuilts.
- Notes in `longDescription` that GNOME needs the AppIndicator extension to show the tray icon to allow to end the application process, as Recordly keeps running after its windows are hidden.

### Testing

On x86_64-linux with GNOME on Wayland: screen recording through the portal picker, webcam overlay, microphone, and system audio all record and play back in the editor. The wallpapers are served from the app's built-in server again.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/601624
base-commit: 7910eca30925496634be432afc963de13b83b33c
