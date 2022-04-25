From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-rime: support custom data dir from environment variable for nixos and nix specially
Date: Mon, 25 Apr 2022 13:44:19 +0000
Message-ID: <167032.c1108595812@nixpkgs.nixlore.dev>
In-Reply-To: <167032@nixpkgs.nixlore.dev>
References: <167032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167032#issuecomment-1108595812
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your problem may not be caused by this pr.

***Configuration***
```
    i18n.inputMethod = {
      enabled = "fcitx5";
      fcitx5.addons = with pkgs; [ fcitx5-rime ];
      fcitx5.enableRimeData = true; # equal: fcitx5.addons = with pkgs; [ pkgs.rime-data ]; 
    };
    services.xserver.desktopManager.runXdgAutostartIfNone = true; # Because of WM instead of DE, this lets fcitx5 to start automatically in anthor pr which has been replaced by a systemd service.
```

P.S. This is only for rime-data because this pr is for this. If you want to use your own configuration of rime, you should put them under `~/.local/share/fcitx5/rime`.

***Tested environment***
- WM: xmonad without DE (started by sddm)
- fcitx5 can work under alacritty
- Tested by `build-vm` without home-manager and other configuration of desktop and IM.

***About environment variable***
It is possibly useless to set these environment from fcitx to fcitx5, because both of them are read by fcitx5. The problem you have may be that these variables are not in your environment by default. However, they are defined by `environment.variables` which should be loaded by your services by default.

***Other tips***
Another pr makes fcitx5 starting by xdg autostart instead of systemd service. You should also check whether your fcitx5 is started by default. For example, if you are using a de like gnome, you may set it is started in your gnome settings.  If you are using a wm without dex, `services.xserver.desktopManager.runXdgAutostartIfNone` should be set.
