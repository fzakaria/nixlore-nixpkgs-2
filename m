From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: 0.19.0 -> 0.20.0
Date: Sat, 24 Jun 2023 05:59:36 +0000
Message-ID: <239389.r1496247038@nixpkgs.nixlore.dev>
In-Reply-To: <239389@nixpkgs.nixlore.dev>
References: <239389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239389#pullrequestreview-1496247038
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Old configuration from 0.19.0 still works with my plasma/wayland setup.

---

The new introduced greeter-on-wayland requires additional `kirigami2` and `layer-shell-qt` plugins added into sddm's `buildInputs`, and the following configurations (copied from [Arch wiki](https://wiki.archlinux.org/title/SDDM#KDE_/_KWin)):
```nix
services.xserver.sddm.settings = {
  General.GreeterEnvironment = "QT_WAYLAND_SHELL_INTEGRATION=layer-shell";
  General.DisplayServer = "wayland";
  General.InputMethod = "";
  Wayland.CompositorCommand = "${pkgs.kwin}/bin/kwin_wayland --no-global-shortcuts --no-lockscreen --inputmethod maliit-keyboard --locale1";
};
```
And it works for me, :tada: completely without X server! I'm also able to login into and logout from the plasma/wayland session.

I'm not sure if `kirigami2` and `layer-shell-qt` should be wrapped directly into sddm, or should be retrieved from system profile. `kirigami2` is already [in systemPackages for sddm](https://github.com/NixOS/nixpkgs/blob/5cd86a0a8a210dd6f729cbaf183a5577075fbe9a/nixos/modules/services/x11/desktop-managers/plasma5.nix#L221), but cannot be not picked up by greeter-on-wayland setup. Not really sure why.

Have not yet successfully make the wayland greeter work inside NixOS tests. The greeter just exited any without useful message.
