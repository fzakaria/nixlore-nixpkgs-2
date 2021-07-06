From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fcitx5 doesn't work on GNOME Wayland
Date: Tue, 06 Jul 2021 14:41:01 +0000
Message-ID: <129442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129442
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Fcitx 5 doesn't work on Wayland.

**To Reproduce**
Enable GNOME 4 & Fcitx 5.

```nix
{
  services.xserver = {
    displayManager.gdm.enable = true;
    desktopManager.gnome.enable = true;
  };
  i18n.inputMethod = {
    enabled = "fcitx5";
   fcitx5.addons = with pkgs; [ fcitx5-mozc ];
  };
}
```

1. Configure Fcitx with Mozc
1. Make sure no browser processes (ex. google-chrome, firefox) are not running
1. Open a browser app **via the GNOME application launcher**
1. **Can't enable Mozc in the browser session** (can't switch input method, can't make Mozc working even if we switch the input method by `fcitx5-remote`)
1. Kill the browser sessions
1. Open a browser app **via command line in a terminal**
1. This time we can make Mozc working

**Expected behavior**
Fcitx 5 & Mozc is working in a browser session run by the GNOME application launcher.

**Notify maintainers**
@poscat0x04 @Vonfry 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.45, NixOS, 21.11.20210626.f84d5fb (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 3.0pre20200829_f156513`
 - channels(root): `""`
 - channels(sei40kr): `"nixpkgs-21.05.1205.b72bde7c4a1"`
 - nixpkgs: `/home/sei40kr/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129442
