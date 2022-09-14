From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ibus + KDE: change input layout when I plug a new keyboard
Date: Wed, 14 Sep 2022 14:13:31 +0000
Message-ID: <191195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191195
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I have ibus installed and configured to provide multiples input layouts (azerty, bépo and a LaTeX table mode to convert automatically `\delta` into δ)… I can nicely switch between the layouts using `Win-space` and I have a nice KDE Plasma applet that tells me in which mode I am… so far the integration was quite nice. However when I plug a new keyboard, the layout is reset (I guess not by ibus, as ibus still thinks that I'm using bépo while I am in azerty… meaning that I need to first change to azerty and then change again to bépo for the change to apply).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install KDE plasma and ibus:
```
  services.xserver.displayManager.sddm.enable = true;
  services.xserver.desktopManager.plasma5.enable = true;
  i18n.inputMethod = {
    enabled = "ibus";
    ibus.engines = with pkgs.ibus-engines; [ table table-others ];
  };
```
2. Logout/Login
3. Open the "Preference ibus" program and add new input methods. I personally added `fr > azerty`, `fr > bépo` and `Other > LaTeX`. Then, you should see in the plasma systray an applet with the current layout. To change the layout, either use the applet or the default Win+Space shortcut.
4. Plug a new usb keyboard (you can also use a graphical tablet, it surely have a keyboard configured)
5. See that your old configuration is gone

I also reported a bug in ibus https://github.com/ibus/ibus/issues/2446 and here https://bugs.kde.org/show_bug.cgi?id=459105
### Expected behavior

I expect my global configuration to stay constant even if I change my keyboard.


### Notify maintainers
@NixOS/qt-kde @ttuegel @yana @gebner

### Metadata

I'm runing NixOs unstable from 1ffba9f2f68

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191195
