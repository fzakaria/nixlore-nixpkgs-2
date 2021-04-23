From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Impossible to render any project in Kdenlive
Date: Fri, 23 Apr 2021 08:57:46 +0000
Message-ID: <120315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120315
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When rendering any video project in Kdenlive (even the most simple project), the render aborts at the end with an error, but is seems that the final output rendered file still look correct... But it's very strange to have this crashed, so I'm curious if anyone can reproduce. Here is the warning (translated):

```
Rendering of /tmp/kdenlive_bug/rendu.mp4 crashed
[mp4 @ 0x7f23ac000f40] Using AVStream.codec to pass codec parameters to muxers is deprecated, use AVStream.codecpar instead. [mp4 @ 0x7f23ac000f40] Using AVStream.codec to pass codec parameters to muxers is deprecated, use AVStream.codecpar instead."
```

I'm not sure if the problem is on Kdenlive or Nix package and I can't even try the appimage because it fails due to this error:
```
** (kdenlive:22351): CRITICAL **: 10:39:59.147: gst_audio_format_from_string: assertion 'format != NULL' failed
qrc:/qml/kdenliveclipmonitor.qml:1:1: plugin cannot be loaded for module "QtQuick.Controls": The plugin '/nix/store/kbzb8fa62ccvfpqx0xa5bglsgyx9jdh6-qtquickcontrols2-5.15.2-bin/lib/qt-5.15.2/qml/QtQuick/Controls.2/libqtquickcontrols2plugin.so' uses incompatible Qt library. (5.15.0) [release] 
     import QtQuick.Controls 2.4 
     ^
/home/me/.cache/appimage-run/a5a6447ad7b3ffe01e02b1c6540bbda31b4e7293feea7e661728f04c12c6b815/AppRun: line 42: 22351 Segmentation fault      (core dumped) kdenlive --config kdenlive-appimagerc $@
```

I'm thinking that because I can't export any project, the problem may be on nix side (who would release a version where no project can be exported?), but I there is also a [bug report](https://bugs.kde.org/show_bug.cgi?id=435127) on Kdenlive.

**To Reproduce**
Steps to reproduce the behavior:
1. Install Kdenlive (tested with `Kdenlive 20.12.2`, installed from lastest unstable `d235056d6d6`) with `nix-env`
2. Create a new project, and import (drag/drop in timeline) a single movie clip (I attach the one I used)
3. Render the project (` Ctrl+Return`, can be any output, mp4, webm...)
4. At the end of the render, a message says that the rendering fails.

**Screenshots**

![image](https://user-images.githubusercontent.com/2164118/115846350-1ac69f80-a422-11eb-8cd5-d3564d41b0e2.png)

Here is the clip I used (yes it's just black, and I named it `/tmp/kdenlive_bug/MVI_4847_cut.mp4`)
https://user-images.githubusercontent.com/2164118/115846519-48abe400-a422-11eb-9c88-af1d88310d37.mp4

and [here](https://bugs.kde.org/attachment.cgi?id=137817) is the .kdenlive project.

**Notify maintainers**
@ttuegel 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.93, NixOS, 21.03pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(root): `"nixos-unstable-21.03pre267299.5ff6700bb82, nixos-21.03pre267299.5ff6700bb82"`
 - channels(me): `"local-nixos-unstable-21.05pre283883.d235056d6d6, home-manager, local-nixpkgs-unstable-21.03pre267409.f5daa8ab31f, nixos-20-03-20.03.3324.929768261a3, test, nixos-unstable-21.03pre250162.34ad166a830"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120315
