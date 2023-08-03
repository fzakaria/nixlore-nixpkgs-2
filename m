From: "name-snrl" <name-snrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Anki-bin: fatal runtime error when start with `QT_QPA_PLATFORMTHEME=qt5ct`
Date: Thu, 03 Aug 2023 13:02:54 +0000
Message-ID: <246960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246960
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After upgrading to nixpkgs with qt6ct support #220054, anki-bin only starts with `QT_QPA_PLATFORMTHEME=`. This is a problem with anki-bin, anki runs fine

### Steps To Reproduce
Steps to reproduce the behavior:
1. add qt options to your configuration:
```nix
  qt.enable = true;
  qt.platformTheme = "qt5ct";
```
2. run anki

### Expected behavior
Anki is running fine

### Additional context
```fish
name_snrl in ~
> anki
Anki starting...
Initial setup...
Running with temporary Qt5 compatibility shims.
Run with DISABLE_QT5_COMPAT=1 to confirm compatibility with Qt6.
Preparing to run...
Qt warning: In /nix/store/5074yaq8nx3nzg3ir1lvb4zsiwy1knyx-qt5ct-1.7/lib/qt-5.15.9/plugins/platformthemes/libqt5ct.so:
  Plugin uses incompatible Qt library (5.15.0) [release]
Qt warning: In /nix/store/2w9dx3p0pna6qhvqbd2gwr161fnd35v9-qtstyleplugin-kvantum-1.0.10/lib/qt-5.15.9/plugins/styles/libkvantum.so:
  Plugin uses incompatible Qt library (5.15.0) [release]
Qt warning: In /nix/store/5074yaq8nx3nzg3ir1lvb4zsiwy1knyx-qt5ct-1.7/lib/qt-5.15.9/plugins/styles/libqt5ct-style.so:
  Plugin uses incompatible Qt library (5.15.0) [release]
Qt warning: In /nix/store/61144vb0azc42vdgrimmn2r54d4icqlr-fcitx5-qt-5.0.17/lib/qt-5.15.9/plugins/platforminputcontexts/libfcitx5platforminputcontextplugin.so:
  Plugin uses incompatible Qt library (5.15.0) [release]

thread 'main' has overflowed its stack
fatal runtime error: stack overflow
```

The same errors about incompatibility of libraries, but it runs:
```fish
name_snrl in ~ took 7s
x QT_QPA_PLATFORMTHEME= anki
Anki starting...
Initial setup...
Running with temporary Qt5 compatibility shims.
Run with DISABLE_QT5_COMPAT=1 to confirm compatibility with Qt6.
Preparing to run...
Qt warning: In /nix/store/5074yaq8nx3nzg3ir1lvb4zsiwy1knyx-qt5ct-1.7/lib/qt-5.15.9/plugins/platformthemes/libqt5ct.so:
  Plugin uses incompatible Qt library (5.15.0) [release]
Qt warning: In /nix/store/61144vb0azc42vdgrimmn2r54d4icqlr-fcitx5-qt-5.0.17/lib/qt-5.15.9/plugins/platforminputcontexts/libfcitx5platforminputcontextplugin.so:
  Plugin uses incompatible Qt library (5.15.0) [release]
Qt warning: In /nix/store/2w9dx3p0pna6qhvqbd2gwr161fnd35v9-qtstyleplugin-kvantum-1.0.10/lib/qt-5.15.9/plugins/styles/libkvantum.so:
  Plugin uses incompatible Qt library (5.15.0) [release]
Qt warning: In /nix/store/5074yaq8nx3nzg3ir1lvb4zsiwy1knyx-qt5ct-1.7/lib/qt-5.15.9/plugins/styles/libqt5ct-style.so:
  Plugin uses incompatible Qt library (5.15.0) [release]
Starting main loop...
conf key heatmap should be fetched with col.get_config(), and saved with col.set_config()
conf key heatmap should be fetched with col.get_config(), and saved with col.set_config()
conf key heatmap should be fetched with col.get_config(), and saved with col.set_config()
Error in atexit._run_exitfuncs:
Traceback (most recent call last):
  File "/home/name_snrl/.local/share/Anki2/addons21/111623432/external/sentry_sdk/worker.py", line 66, in start
    self._thread = threading.Thread(
  File "threading", line 845, in __init__
  File "threading", line 1239, in _make_invoke_excepthook
RuntimeError: sys.excepthook is None
Error in atexit._run_exitfuncs:
Traceback (most recent call last):
  File "logging", line 2141, in shutdown
  File "logging", line 1066, in flush
RuntimeError: wrapped C/C++ object of type ErrorHandler has been deleted

name_snrl in ~ took 21s
```

### Notify maintainers
@mahmoudk1000 @Atemu

### Metadata
```fish
> nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.6-zen1, NixOS, 23.11 (Tapir), 23.11.20230801.9e1960b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/fc0ajx4015sh8i65iwb8qd3vap3wswpr-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246960
