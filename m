From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dotnetCorePackages.fetchNupkg: add Wayland libs to Avalonia.Wayland
Date: Sat, 12 Dec 2026 20:34:35 +0000
Message-ID: <601531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601531
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar to #582301. This resolves issues with some apps falling back to XWayland.

strace of `openutau` before change:
```
openat(".../OpenUtau-0.1.576/lib/OpenUtau/libwayland-client.so.0")   = -1 ENOENT (No such file or directory)
  openat(".../dotnet-runtime-10.0.15/.../libwayland-client.so.0")      = -1 ENOENT (No such file or directory)
  openat(".../libx11-1.8.14/lib/libwayland-client.so.0")               = -1 ENOENT (No such file or directory)
    ... 83 failed lookups in total ...
  openat(".../libx11-1.8.14/lib/libX11.so.6")                          = 143
  connect(143, sun_path=@"/tmp/.X11-unix/X2")                          = 0
```
after change:
```
  openat(".../wayland-1.26.0/lib/libwayland-client.so.0")              = 133
  connect(133, sun_path=".../run/wayland-1")                           = 0
  openat(".../wayland-1.26.0/lib/libwayland-cursor.so.0")              = 140
  openat(".../wayland-1.26.0/lib/libwayland-egl.so.1")                 = 186
```
Verified `melonloader-installer` opens as native Wayland now

Also dropping the hardcoded runtimeDeps in `wheelwizard`

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/601531
base-commit: db7fbe5da83ab225e14511c3e77ffc9721b4f8b6
