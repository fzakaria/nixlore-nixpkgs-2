From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Screen recording on Plasma/Wayland does not work
Date: Wed, 23 Jun 2021 00:25:08 +0000
Message-ID: <127849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127849
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**To Reproduce**
Steps to reproduce the behavior:
1. Setup a plasma/wayland session as per #117102
2. Start OBS (version 27 or later)
3. Pipewire-based screen and window sources show an empty window instead of a source window picker.

**Additional context**
OBS logs a warning: `warning: [pipewire] Failed to create session, denied or cancelled by user`

Journal contains the following, hinting that the problem is with xdg-desktop portal.
```
org.freedesktop.impl.portal.desktop.kde[18384]: xdp-kde-screencast: CreateSession called with parameters:
org.freedesktop.impl.portal.desktop.kde[18384]: xdp-kde-screencast:     handle:  "/org/freedesktop/portal/desktop/request/1_83/obs1"
org.freedesktop.impl.portal.desktop.kde[18384]: xdp-kde-screencast:     session_handle:  "/org/freedesktop/portal/desktop/session/1_83/obs1"
org.freedesktop.impl.portal.desktop.kde[18384]: xdp-kde-screencast:     app_id:  ""
org.freedesktop.impl.portal.desktop.kde[18384]: xdp-kde-screencast:     options:  QMap()
org.freedesktop.impl.portal.desktop.kde[18384]: xdp-kde-screencast: zkde_screencast_unstable_v1 does not seem to be available
org.freedesktop.impl.portal.desktop.kde[18384]: xdp-kde-session: "org.freedesktop.impl.portal.Session"
org.freedesktop.impl.portal.desktop.kde[18384]: xdp-kde-session: "Close"
org.freedesktop.impl.portal.desktop.kde[18384]: xdp-kde-session: "/org/freedesktop/portal/desktop/session/1_83/obs1"
```

`qdbus org.kde.KWin /KWin supportInformation` reports that kwin5_plugin_screencast plugin is available and loaded so the problem seems to be only that the portal can't see it.

**Notify maintainers**
@ttuegel @nyanloutre listed as plasma maintainers
@peterhoeg seems to have been working on wayland-specific stuff for plasma

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.44, NixOS, 21.11.git.48d4ff23813M (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.11pre296557.33d42ad7cf2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: libsForQt514.xdg-desktop-portal-kde
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127849
