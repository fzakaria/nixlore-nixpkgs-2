From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_qgnomeplatform:_0.8.4_=E2=86=92_0.9.1?=
Date: Mon, 24 Jul 2023 13:01:54 +0000
Message-ID: <245166.c1647869834@nixpkgs.nixlore.dev>
In-Reply-To: <245166@nixpkgs.nixlore.dev>
References: <245166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245166#issuecomment-1647869834
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Observations:

### GNOME

`QT_LOGGING_RULES="qt.qpa.qgnomeplatform*=true"` says `xdg-desktop-portal` backend is used.

A matrix of no-preference, prefer-dark color scheme & Adwaita, Adwaita-dark gtk theme with no QT_STYLE_OVERRIDE set:

| ![](https://github.com/NixOS/nixpkgs/assets/20080233/1705811b-a0fd-4204-a568-da1ffffd5a69) | ![](https://github.com/NixOS/nixpkgs/assets/20080233/47ce0807-77c2-474c-9022-3e4d8a9fe4b3) | ![](https://github.com/NixOS/nixpkgs/assets/20080233/b96d419d-6330-4fb1-8261-b3c4a9b498bf) | ![](https://github.com/NixOS/nixpkgs/assets/20080233/30898563-c096-452a-9ed9-456ea3cfae06)
|---|---|---|---|

However, when setting `QT_STYLE_OVERRIDE=adwaita` under prefer-dark color scheme and Adwaita gtk theme, things seem to mess up, you have to use `QT_STYLE_OVERRIDE=adwaita-dark` or unset the variable to make the entire view go dark.

https://github.com/NixOS/nixpkgs/assets/20080233/3d5045c7-6e4e-4041-8bcf-af24661a905d

### Cinnamon

`QT_LOGGING_RULES="qt.qpa.qgnomeplatform*=true"` says GSettings backend is used, I saw https://github.com/FedoraQt/QGnomePlatform/blob/0.9.1/src/common/gnomesettings.cpp#L85

In Cinnamon 5.8 when changing appearance, [both GTK theme and dark mode preference](https://github.com/linuxmint/cinnamon/commit/0f9ef1688556e61413e56419e50e59812eae5a11) will update. With a first look things sound good, but looking at the logs only gtk-theme gsetting property change are detected, and after restarting fcitx5-config-qt was messed up like the previous screenshot. I might do a Fedora Cinnamon installation later to confirm this, but I don't think it knows `org.x.apps.portal`. A workaround is manually `gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'`

### Xfce

GSettings backend is used.

I got `qt.qpa.qgnomeplatform: Could not find color scheme  ""` warnings on both Qt5, Qt6 apps. Things look the simplest here. When GTK theme contains "-dark", prefer dark theme (shown in the debug outputs) will be true.
