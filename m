From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6ct and qt6Packages.qtstyleplugins-kvantum are not working together
Date: Tue, 25 Jul 2023 06:15:02 +0000
Message-ID: <239909.c1649188662@nixpkgs.nixlore.dev>
In-Reply-To: <239909@nixpkgs.nixlore.dev>
References: <239909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239909#issuecomment-1649188662
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce an issue with inconsistent looking themes, but qt6ct works with kvantum for me. I have some dark theming in qt5 and qt6, but the style is inconsistent.

In addition to your settings, I also have this in `.config/qt6ct/qt6ct.conf`:
```ini
[Appearance]
style=kvantum
…
```

My `.config/Kvantum/kvantum.config`:
```ini
[General]
theme=KvArcDark
```

Config, that I have that is related to theming:
```
  environment.systemPackages = with pkgs; [
      arc-kde-theme
      libsForQt5.frameworkintegration
      kde-gtk-config
      kwayland-integration
      qt5.qtwayland
      libsForQt5.qtstyleplugin-kvantum
      qt6.qtwayland
      kvantumQt6
      qt6ct
      qtstyleplugin-kvantum-qt4
  ];

    environment.variables = {
      QT_STYLE_OVERRIDE = "kvantum";
      QT_QPA_PLATFORMTHEME = lib.mkForce "qt6ct";
  };

    qt = {
      enable = true;
      platformTheme = "qt5ct";
    };
```
