From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kf.coreaddons: no metadata found in ... Failed to extract plugin meta data from ...
Date: Wed, 10 Nov 2021 08:22:41 +0000
Message-ID: <145323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145323
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Since I upgraded my nixos unstable (to `a4bf4434570`), I get strange errors from time to time about `kf.coreaddons`. For instance, if I start Dolphin from the Konsole, I get:

```
$ dolphin
Qt: Session management error: Could not open network socket
kf.coreaddons: no metadata found in "/run/current-system/sw/lib/qt-5.15.2/plugins/kf5/kio/desktop.so" "Failed to extract plugin meta data from '/nix/store/8b9xb90nzyi79fv2h70amkql6xyqidh2-plasma-workspace-5.22.5/lib/qt-5.15.2/plugins/kf5/kio/desktop.so'"
kf.coreaddons: no metadata found in "/run/current-system/sw/lib/qt-5.15.2/plugins/kf5/kio/applications.so" "Failed to extract plugin meta data from '/nix/store/8b9xb90nzyi79fv2h70amkql6xyqidh2-plasma-workspace-5.22.5/lib/qt-5.15.2/plugins/kf5/kio/applications.so'"
kf.coreaddons: no metadata found in "/nix/store/q052xvyb8b6ib2mj2a55jfwzlzc2xqnz-plasma-workspace-5.21.5/lib/qt-5.15.2/plugins/kf5/kio/applications.so" "Failed to extract plugin meta data from '/nix/store/q052xvyb8b6ib2mj2a55jfwzlzc2xqnz-plasma-workspace-5.21.5/lib/qt-5.15.2/plugins/kf5/kio/applications.so'"
kf.coreaddons: no metadata found in "/nix/store/q052xvyb8b6ib2mj2a55jfwzlzc2xqnz-plasma-workspace-5.21.5/lib/qt-5.15.2/plugins/kf5/kio/desktop.so" "Failed to extract plugin meta data from '/nix/store/q052xvyb8b6ib2mj2a55jfwzlzc2xqnz-plasma-workspace-5.21.5/lib/qt-5.15.2/plugins/kf5/kio/desktop.so'"
kf.coreaddons: no metadata found in "/nix/store/58a3h83r65fb5l7ic34q9r25vbiiys78-kdelibs4support-5.81.0/lib/qt-5.15.2/plugins/kf5/kio/metainfo.so" "Failed to extract plugin meta data from '/nix/store/58a3h83r65fb5l7ic34q9r25vbiiys78-kdelibs4support-5.81.0/lib/qt-5.15.2/plugins/kf5/kio/metainfo.so'"
kf.coreaddons: no metadata found in "/nix/store/76khzgyz5459f6vs5hmlxxkf6rld0i1y-baloo-5.81.0-bin/lib/qt-5.15.2/plugins/kf5/kio/timeline.so" "Failed to extract plugin meta data from '/nix/store/76khzgyz5459f6vs5hmlxxkf6rld0i1y-baloo-5.81.0-bin/lib/qt-5.15.2/plugins/kf5/kio/timeline.so'"
kf.coreaddons: no metadata found in "/nix/store/76khzgyz5459f6vs5hmlxxkf6rld0i1y-baloo-5.81.0-bin/lib/qt-5.15.2/plugins/kf5/kio/tags.so" "Failed to extract plugin meta data from '/nix/store/76khzgyz5459f6vs5hmlxxkf6rld0i1y-baloo-5.81.0-bin/lib/qt-5.15.2/plugins/kf5/kio/tags.so'"
kf.coreaddons: no metadata found in "/nix/store/76khzgyz5459f6vs5hmlxxkf6rld0i1y-baloo-5.81.0-bin/lib/qt-5.15.2/plugins/kf5/kio/baloosearch.so" "Failed to extract plugin meta data from '/nix/store/76khzgyz5459f6vs5hmlxxkf6rld0i1y-baloo-5.81.0-bin/lib/qt-5.15.2/plugins/kf5/kio/baloosearch.so'"
kf.coreaddons: no metadata found in "/run/current-system/sw/lib/qt-5.15.2/plugins/kf5/kio/desktop.so" "Failed to extract plugin meta data from '/nix/store/8b9xb90nzyi79fv2h70amkql6xyqidh2-plasma-workspace-5.22.5/lib/qt-5.15.2/plugins/kf5/kio/desktop.so'"
kf.coreaddons: no metadata found in "/run/current-system/sw/lib/qt-5.15.2/plugins/kf5/kio/applications.so" "Failed to extract plugin meta data from '/nix/store/8b9xb90nzyi79fv2h70amkql6xyqidh2-plasma-workspace-5.22.5/lib/qt-5.15.2/plugins/kf5/kio/applications.so'"
[...]
kf.coreaddons: no metadata found in "/nix/store/76khzgyz5459f6vs5hmlxxkf6rld0i1y-baloo-5.81.0-bin/lib/qt-5.15.2/plugins/kf5/kio/tags.so" "Failed to extract plugin meta data from '/nix/store/76khzgyz5459f6vs5hmlxxkf6rld0i1y-baloo-5.81.0-bin/lib/qt-5.15.2/plugins/kf5/kio/tags.so'"
kf.coreaddons: no metadata found in "/nix/store/76khzgyz5459f6vs5hmlxxkf6rld0i1y-baloo-5.81.0-bin/lib/qt-5.15.2/plugins/kf5/kio/baloosearch.so" "Failed to extract plugin meta data from '/nix/store/76khzgyz5459f6vs5hmlxxkf6rld0i1y-baloo-5.81.0-bin/lib/qt-5.15.2/plugins/kf5/kio/baloosearch.so'"
inotify_add_watch(/tmp/nix-build-bespokesynth-1.0.0-4a74e80.drv-0) failed: (Permission denied)
inotify_add_watch(/tmp/systemd-private-c222aaf4bf5249aaad0eb6bb05709729-cups.service-9sDrcT) failed: (Permission denied)
inotify_add_watch(/tmp/systemd-private-c222aaf4bf5249aaad0eb6bb05709729-ModemManager.service-UtkAeg) failed: (Permission denied)
inotify_add_watch(/tmp/systemd-private-c222aaf4bf5249aaad0eb6bb05709729-nscd.service-99uqoK) failed: (Permission denied)
inotify_add_watch(/tmp/systemd-private-c222aaf4bf5249aaad0eb6bb05709729-systemd-logind.service-up0h0w) failed: (Permission denied)
inotify_add_watch(/tmp/systemd-private-c222aaf4bf5249aaad0eb6bb05709729-systemd-timesyncd.service-sjnSQY) failed: (Permission denied)
inotify_add_watch(/tmp/systemd-private-c222aaf4bf5249aaad0eb6bb05709729-upower.service-BpRfSz) failed: (Permission denied)
inotify_add_watch(/tmp/systemd-private-c222aaf4bf5249aaad0eb6bb05709729-vboxnet0.service-AIBo8f) failed: (Permission denied)
```

I can't see any special misbehavior after (Konsole seems to work fine), but I may not have tested all functionalities. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. From KDE Plasma 5, start Dolphin in Konsole.

### Notify maintainers
@NixOS/qt-kde

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145323
