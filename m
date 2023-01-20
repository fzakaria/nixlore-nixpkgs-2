From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't start Amarok from the icon in the KDE menu
Date: Fri, 20 Jan 2023 15:26:29 +0000
Message-ID: <211785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211785
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If I start Amarok using `amarok` it works fine. But if I start it from the desktop entry in the KDE menu, it fails with an error:
```
The name org.kde.amarok was not provided by any .service files 
```

![image](https://user-images.githubusercontent.com/2164118/213732598-52586e77-9562-4539-9d3c-c3013e1bc28b.png)

If I right click on the entry, it points me to this file:
```
$ cat /nix/store/nlihhynqxz523mhjlpy65p2bskwkvh4a-amarok-2.9.71/share/applications/org.kde.amarok.desktop
[Desktop Entry]
Type=Application
Version=1.0
Name=Amarok
StartupWMClass=amarok
# …
# Add pure audio formats here, for other formats see amarok_*.desktop files
# See bug 242292
MimeType=audio/aac;audio/mp4;audio/mpeg;audio/mpegurl;audio/vnd.rn-realaudio;audio/vorbis;audio/x-flac;audio/x-mp3;audio/x-mpegurl;audio/x-ms-wma;audio/x-musepack;audio/x-oggflac;audio/x-pn-realaudio;audio/x-scpls;audio/x-speex;audio/x-vorbis;audio/x-wav;application/x-ogm-audio;audio/x-vorbis+ogg;audio/ogg;
X-DocPath=amarok/index.html
…
X-KDE-Protocols=http
DBusActivatable=true
Terminal=false
Categories=Qt;KDE;AudioVideo;Audio;Player;
```
My guess is that `DBusActivatable=true` causes some issue. It might be related to https://github.com/NixOS/nixpkgs/issues/138956

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install in NixOs amarok (tested on 6dccdc458512abce8d19f74195bb20fdb067df50):
```
environment.systemPackages = with pkgs; [ amarok ];
services.xserver.displayManager.sddm.enable = true;
services.xserver.desktopManager.plasma5.enable = true;
```

I also tried to set
```
services.dbus.packages = with pkgs; [
    amarok
  ];
```
just in case, but it does not work either.

### Notify maintainers
@peterhoeg

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211785
