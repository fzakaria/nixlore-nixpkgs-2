From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox: allow sandbox access to graphics drivers
Date: Sun, 27 Mar 2022 16:02:21 +0000
Message-ID: <165964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165964
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox uses a sandboxing model that only allows access to paths that
were previously explicitly granted. We can only add granular permissions
to a specific sandbox by patching, because setting LD_LIBRARY_PATH would
affect all of them.

To use hardware decoding via VA-API with Firefox 98.0.2 one needs to
head to `about:config` and enable `media.ffmpeg.vaapi.enabled`.

Once RFC121 has passed this should to be updated.

Closes: #157061

###### Testing

Test this change by starting firefox with `MOZ_LOG="PlatformDecoderModule:5" `, head to `about:config` and enable `media.ffmpeg.vaapi.enabled`. Then try playing video content within Firefox.

If it works you should see roughly the following
```
libva info: VA-API version 1.13.0
libva info: Trying to open /run/opengl-driver/lib/dri/radeonsi_drv_video.so
libva info: Found init function __vaDriverInit_1_13
libva info: va_openDriver() returns 0
[AVHWDeviceContext @ 0x7fc19f35f540] Format 0x3231564e -> nv12.
[AVHWDeviceContext @ 0x7fc19f35f540] Format 0x30313050 -> p010le.
[AVHWDeviceContext @ 0x7fc19f35f540] Format 0x36313050 -> unknown.
[AVHWDeviceContext @ 0x7fc19f35f540] Format 0x30323449 -> yuv420p.
[AVHWDeviceContext @ 0x7fc19f35f540] Format 0x32315659 -> yuv420p.
[AVHWDeviceContext @ 0x7fc19f35f540] Format 0x56595559 -> unknown.
[AVHWDeviceContext @ 0x7fc19f35f540] Format 0x32595559 -> yuyv422.
[AVHWDeviceContext @ 0x7fc19f35f540] Format 0x59565955 -> uyvy422.
[AVHWDeviceContext @ 0x7fc19f35f540] Format 0x41524742 -> bgra.
[AVHWDeviceContext @ 0x7fc19f35f540] Format 0x41424752 -> rgba.
[AVHWDeviceContext @ 0x7fc19f35f540] Format 0x58524742 -> bgr0.
[AVHWDeviceContext @ 0x7fc19f35f540] Format 0x58424752 -> rgb0.
[AVHWDeviceContext @ 0x7fc19f35f540] VAAPI driver: Mesa Gallium driver 21.3.7 for AMD Radeon RX 5700 (NAVI10, DRM 3.44.0, 5.16.15, LLVM 13.0.1).
[AVHWDeviceContext @ 0x7fc19f35f540] Driver not found in known nonstandard list, using standard behaviour.
```
###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/165964
base-commit: 4e6f36cc07572bb6755c15239bda3528c6408644
