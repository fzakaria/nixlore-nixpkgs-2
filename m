From: "CyberT3C" <CyberT3C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Sat, 12 Jul 2025 17:41:28 +0000
Message-ID: <225743.c3065905748@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3065905748
X-GitHub-Login: CyberT3C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@CyberT3C](https://github.com/CyberT3C) With your suggestion I managed to have the camera kind-of-work (but not enough yet):
> 
> * The camera is detected in pipewire (I use qpwgraph to visualize it)
> * but I have to disable the ~20 v4l2 devices to keep only the libcamera one
> * With that change I managed to get a camera working with a dedicated software ("snapshot"), which is using pipewire
> * But firefox doesn’t seem to connect to pipewire at all (in spite of `media.webrtc.camera.allow-pipewire` in about:config being set to true), and same for chromium (I didn’t insist too long on that one since I’m not using it usually)
> 
> It seems like the issue is on firefox (installed via home-manager `programs.firefox.enable = true`) side but I don’t know what I did wrong here

Do you see the camera flashlight when using it with my patch?

For Browser support you also need "Portal Framework"! which will handle access requests, so you get a "allow or deny popup"
!IMPORTANT you have to set a backend which supports cameras. This messed me up ealrlier. The default backend for XDG is 'wlr' and that one does not support cams, so you wont get any popup even if you configured everything fine - HAHA ;(

The same principle applies to every browser. Enable Piprewire and XDG. I test Firefox, Brave and Chromium. They all worked.

``` nix
  # camera browser support
  # XDG Portal aktivieren
  xdg.portal = {
    enable = true;
# !!!! CHANGE BACKEND WRL DOES NOT SUPPORT CAMs atm
    extraPortals = with pkgs; [
      xdg-desktop-portal-gnome  # oder
    ];
  };

# i think you can enable it directly in the nix conf but i did it manually in about:config
# preferences is just my guess haven't looked it up
  programs.firefox = {
    enable = true;
    preferences = {
      "media.webrtc.camera.allow-pipewire" = true;
      "widget.use-xdg-desktop-portal.file-picker" = 1;
    };
  };
```
