From: "buehlefs" <buehlefs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vivaldi: Enable wayland support
Date: Sat, 12 Jun 2021 09:20:17 +0000
Message-ID: <126652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126652
X-GitHub-Login: buehlefs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Vivaldi under wayland does not support screen sharing (and runs as x11 window).

**To Reproduce**
Steps to reproduce the behavior:
1. start vivaldi in a wayland session with pipewire and correctly configured desktop portals
2. enable pipewire support in the flags (<vivaldi://flags/#enable-webrtc-pipewire-capturer>)
3. try screen sharing here <https://mozilla.github.io/webrtc-landing/gum_test.html>
4. Optionally test screen sharing with firefox-wayland package to make sure wayland screensharing is configured correctly (see also #91218)

**Expected behavior**
Screen sharing should work if pipewire and the correct desktop portals are configured correctly.

**Additional context**
Tracking issue for chrome screen sharing support under wayland: #91218

A possible fix tested in a local nix shell is to add `pipewire` to the build inputs for screen sharing support. Additionally adding `libglvnd` allowed starting vivaldi with the flags `--enable-features=UseOzonePlatform,UseSkiaRenderer,Vulkan --ozone-platform=wayland` to run as a native wayland window.

Suggested changes to the package:
```
# line 11
, enablePipewire ? false , pipewire ? null
, waylandSupport ? false, libglvnd ? null 

# line 42
  ] ++ lib.optional proprietaryCodecs vivaldi-ffmpeg-codecs ++ lib.optional waylandSupport libglvnd ++ lib.optional enablePipewire pipewire;
```
**Notify maintainers**

@badmutex

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.40, NixOS, 21.05.876.60cce7e5e1f (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.05.906.cedcf2565c6, nixos-unstable-21.11pre294801.432fc2d9a67"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: vivaldi
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126652
