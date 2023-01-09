From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.xserver.updateDbusEnvironment don't work if we use sessionPackages
Date: Mon, 09 Jan 2023 08:44:16 +0000
Message-ID: <209847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209847
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updateDbusEnvironment is used for update the DBus activation environment after launching the desktop manager.

The relevant code is：https://github.com/NixOS/nixpkgs/blob/a518c77148585023ff56022f09c4b2c418a51ef5/nixos/modules/services/x11/display-managers/default.nix#L429-L497

***Only*** when we using `services.xserver.displayManager.session` will dbus-update-activation-environment be called and the corresponding file generated

But if we use `services.xserver.displayManager.sessionPackages` directly, the *updateDbusEnvironment* configuration will do nothing!


For example， in gnome，use：

```nix
      services.xserver.displayManager.sessionPackages = [ pkgs.gnome.gnome-session.sessions ];
      services.xserver.updateDbusEnvironment = true;
```
*updateDbusEnvironment* will not work.

Affected Desktop Environments：
- cinnamon
- pantheon
- gnome
- ~xfce (use session)~

cc @bobby285271 @jtojnar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209847
