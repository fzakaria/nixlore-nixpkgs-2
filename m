From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nheko fails to load mediaplayer plugin and cannot play videos
Date: Sun, 27 Feb 2022 17:44:42 +0000
Message-ID: <162103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162103
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Nheko currently cannot play videos in app when they're posted to channels. It seems to indicate that it cannot load the relevant plugins from qtmultimedia.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start Nheko
2. Try to play a video posted to any channel

### Expected behavior
The video should play

### Additional context
Starting Nheko with `QT_DEBUG_PLUGINS=1` gives me the following logs:

```
[qml] [warning] QLibraryPrivate::loadPlugin failed on "/nix/store/vy93y5glgdq0w0acmsfpvw52nmffd29n-qtmultimedia-5.15.3-bin/lib/qt-5.15.3/plugins/mediaservice/libgstmediaplayer.so" : "Cannot load library /nix/store/vy93y5glgdq0w0acmsfpvw52nmffd29n-qtmultimedia-5.15.3-bin/lib/qt-5.15.3/plugins/mediaservice/libgstmediaplayer.so: (/nix/store/ab5xb6va2c5xxgr2sscygx56j4jc56aq-gst-plugins-base-1.20.0/lib/libgstgl-1.0.so.0: undefined symbol: wl_proxy_marshal_flags)" (:0, )
[qml] [warning] defaultServiceProvider::requestService(): no service found for - "org.qt-project.qt.mediaplayer" (:0, )
```
I am running X, not Wayland (under Plasma).

### Notify maintainers
@ekleog @fpletz

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.10, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.1`
 - channels(d): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/6lk1r8frx7rw1spfbfj2hi88fb853w17-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162103
