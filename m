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
Message-ID: <20261213011013.JSsV9M-HgtoEGlcYXJ0AkrvVwdb3yNRv0E0wHMkOB0g@z>

Changelog: https://github.com/webadderallorg/Recordly/releases/tag/v2.0.0

A major release, which needed more than a version bump to build and to record on Wayland.

### Changes to the package

- **Wayland screen capture helper.** 2.0 records through `recordly-portal-cursor`, a Rust program in `electron/native/portal-cursor` that talks to the ScreenCast portal and PipeWire and encodes with GStreamer. Upstream's Linux build compiles it before packaging; without it the app falls back to a browser capture path that is cancelled right away. It is now built as `passthru.portal-cursor` with `rustPlatform.buildRustPackage` and staged where electron-builder picks it up. Its wrapper sets `GST_PLUGIN_SYSTEM_PATH_1_0` to the base, good, bad and ugly plugin sets, which provide the encoders, muxers and `pulsesrc` it uses.
- **`app.isPackaged` is false under the nixpkgs electron.** The existing wallpaper patch already worked around this. 2.0 relies on the same flag to choose `app.asar.unpacked` over `app.asar` for its native helpers and the bundled ffmpeg, so spawning the helper failed with `ENOTDIR`. In the three files where the flag picks the file layout, `postPatch` now checks whether the app path ends in `.asar` instead.
- **Wallpapers.** The editor loads them from the app's built-in local web server, which defaults to `process.resourcesPath/assets`. Under the nixpkgs electron that is Electron's own folder, so no wallpaper appeared. `main.ts` now passes Recordly's `resources/assets` explicitly.
- **`beforePack` hook removed.** It verifies the pinned FFmpeg and whisper.cpp builds that upstream ships in its own downloads and writes license notices for them. We ship neither; ffmpeg comes from nixpkgs on PATH, which the app prefers on Linux anyway.
- **Electron fuses.** electron-builder now flips fuses on the Electron binary in place, so it gets a writable copy of `electron.dist`. The copy is thrown away; the wrapper still runs the nixpkgs `electron`.
- **sherpa-onnx.** The new Parakeet caption engine ships prebuilts that need `stdenv.cc.cc.lib`.
- **`meta.longDescription`.** Hiding the recording controls keeps Recordly running in the tray. GNOME shows tray icons only with the AppIndicator extension, so the description now says so and explains how to bring the controls back.
- `updateScript` also updates the helper's `cargoHash` via `--subpackage portal-cursor`.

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
