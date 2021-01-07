From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdm.service: Two services allocated for the same bus name org.gnome.DisplayManager, refusing operation
Date: Thu, 07 Jan 2021 13:53:26 +0000
Message-ID: <108672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108672
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I updated my system (unstable) channel and now `gdm` refuses to start:

**To Reproduce**
The important parts of my configuration (I hope this is enough to reproduce):

```nix
{ config, pkgs, ... }: {
  imports = [ ./hardware-configuration.nix ];
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  environment.systemPackages = with pkgs; [ libinput iio-sensor-proxy ];
  hardware.sensor.iio.enable = true;
  services.xserver.enable = true;
  services.xserver.libinput.enable = true;
  services.xserver.displayManager.gdm = {
    enable = true;
    wayland = true;
  };
  services.xserver.displayManager.autoLogin = {
    enable = true;
    user = "piegames";
  };
  services.xserver.desktopManager.gnome3.enable = true;
  services.xserver.desktopManager.gnome3.sessionPath =
    [ pkgs.gnome3.gedit pkgs.gnome3.mutter ];
  system.stateVersion = "20.03"; # Did you read the comment?
}
```

I was previously on nixpkgs commit `61525137fd1002f6f2a5eb0ea27d480713362cd5` (something from september 2020), and updated to latest unstable as of 2021-01-06 (cannot easily copy commit atm, maybe `b349d080d79d9d4e7ae3a88d199aa4161ace57f8`).

**Expected behavior**
Gdm starts just fine, just as it did before.

**Notify maintainers**
Gnome team: @hedning @jtojnar @worldofpeace @dasj19 

**Metadata**
- system: `"x86_64-linux"`
- host os: `Linux 5.4.86, NixOS, 21.03pre261529.d9dba88d08a, nixpkgs-unstable-21.03pre261714.44c443a7a60`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.3.10`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- gnome3.gdm
- gnome3.gnome-shell
- gnome3.mutter
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108672
