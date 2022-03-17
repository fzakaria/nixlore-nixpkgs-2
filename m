From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] firefox: add pgo support
Date: Thu, 17 Mar 2022 22:39:16 +0000
Message-ID: <164646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164646
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PGO support is an optimization that the binary builds from Mozilla already have and our source builds currently lack.

This PR is still a work in progress and I have not done any testing on how this affects other consumers of firefox' common.nix.

This is currently rebased on top of #165161. If you want to check out the pgo changes look for the last commit.

---

Tested `firefox` and `firefox-esr` on x86_64-linux.
Build `firefox` on aarch64-linux in progress … currently stuck in the profiling phase, I think it's stuck.

```
created virtual environment CPython3.9.10.final.0-64 in 46ms
  creator CPython3Posix(dest=/build/firefox-98.0.2/mozobj/_virtualenvs/common, clear=False, no_vcs_ignore=False, global=False)
  activators BashActivator,CShellActivator,FishActivator,PowerShellActivator,PythonActivator

(firefox:49839): Gtk-WARNING **: 02:55:38.164: Could not find the icon 'window-minimize-symbolic'. The 'hicolor' theme
was not found either, perhaps you need to install it.
You can get a copy from:
        http://icon-theme.freedesktop.org/releases
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libpci missing (t=1.94067) [GFX1-]: glxtest: libpci missing
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libpci missing (t=1.94067) |[1][GFX1-]: glxtest: libEGL no display (t=1.9409) [GFX1-]: glxtest: libEGL no display
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libpci missing (t=1.94067) |[1][GFX1-]: glxtest: libEGL no display (t=1.9409) |[2][GFX1-]: glxtest: GLX extension missing (t=1.94091) [GFX1-]: glxtest: GLX extension missing
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libpci missing (t=1.94067) |[1][GFX1-]: glxtest: libEGL no display (t=1.9409) |[2][GFX1-]: glxtest: GLX extension missing (t=1.94091) |[3][GFX1-]: glxtest: libEGL no display (t=1.94091) [GFX1-]: glxtest: libEGL no display
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libpci missing (t=1.94067) |[1][GFX1-]: glxtest: libEGL no display (t=1.9409) |[2][GFX1-]: glxtest: GLX extension missing (t=1.94091) |[3][GFX1-]: glxtest: libEGL no display (t=1.94091) |[4][GFX1-]: No GPUs detected via PCI (t=1.94093) [GFX1-]: No GPUs detected via PCI
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libpci missing (t=1.94067) |[1][GFX1-]: glxtest: libEGL no display (t=1.9409) |[2][GFX1-]: glxtest: GLX extension missing (t=1.94091) |[3][GFX1-]: glxtest: libEGL no display (t=1.94091) |[4][GFX1-]: No GPUs detected via PCI (t=1.94093) |[5][GFX1-]: Failed GL context creation for WebRender: 0 (t=2.82433) [GFX1-]: Failed GL context creation for WebRender: 0
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libpci missing (t=1.94067) |[1][GFX1-]: glxtest: libEGL no display (t=1.9409) |[2][GFX1-]: glxtest: GLX extension missing (t=1.94091) |[3][GFX1-]: glxtest: libEGL no display (t=1.94091) |[4][GFX1-]: No GPUs detected via PCI (t=1.94093) |[5][GFX1-]: Failed GL context creation for WebRender: 0 (t=2.82433) |[6][GFX1-]: FEATURE_FAILURE_WEBRENDER_INITIALIZE_UNSPECIFIED (t=2.82437) [GFX1-]: FEATURE_FAILURE_WEBRENDER_INITIALIZE_UNSPECIFIED
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libpci missing (t=1.94067) |[1][GFX1-]: glxtest: libEGL no display (t=1.9409) |[2][GFX1-]: glxtest: GLX extension missing (t=1.94091) |[3][GFX1-]: glxtest: libEGL no display (t=1.94091) |[4][GFX1-]: No GPUs detected via PCI (t=1.94093) |[5][GFX1-]: Failed GL context creation for WebRender: 0 (t=2.82433) |[6][GFX1-]: FEATURE_FAILURE_WEBRENDER_INITIALIZE_UNSPECIFIED (t=2.82437) |[7][GFX1-]: Failed to connect WebRenderBridgeChild. (t=2.82574) [GFX1-]: Failed to connect WebRenderBridgeChild.
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libpci missing (t=1.94067) |[1][GFX1-]: glxtest: libEGL no display (t=1.9409) |[2][GFX1-]: glxtest: GLX extension missing (t=1.94091) |[3][GFX1-]: glxtest: libEGL no display (t=1.94091) |[4][GFX1-]: No GPUs detected via PCI (t=1.94093) |[5][GFX1-]: Failed GL context creation for WebRender: 0 (t=2.82433) |[6][GFX1-]: FEATURE_FAILURE_WEBRENDER_INITIALIZE_UNSPECIFIED (t=2.82437) |[7][GFX1-]: Failed to connect WebRenderBridgeChild. (t=2.82574) |[8][GFX1-]: Fallback WR to SW-WR (t=2.82839) [GFX1-]: Fallback WR to SW-WR
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/164646
base-commit: f5d6b489aaaf208a36667589aa102e452c323053
