From: "royneary" <royneary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Enabling_GNOME=E2=80=99s_experimental_realtime-scheduling_unset?= =?utf-8?q?s_LD=5FLIBRARY=5FPATH?=
Date: Fri, 12 Jun 2020 17:41:04 +0000
Message-ID: <90201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90201
X-GitHub-Login: royneary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I login to a Gnome+Wayland session ``LD_LIBRARY_PATH`` is always empty even though it should have been set in ``/etc/profile``.

I came across this because I have an [issue with SANE](https://github.com/NixOS/nixpkgs/issues/90184). My ``/etc/profile`` sets these two variables (by sourcing ``/nix/store/hh8...q2w-set-environment``):

```
export LD_LIBRARY_PATH="/nix/store/kyyjfjx4i2vgldbxjn7z6nkr1dxb7c05-sane-config/lib/sane"
export SANE_CONFIG_DIR="/nix/store/kyyjfjx4i2vgldbxjn7z6nkr1dxb7c05-sane-config/etc/sane.d"
```

After logging in ``SANE_CONFIG_DIR`` is set correctly but ``LD_LIBRARY_PATH`` is empty. When I login to a Gnome+XServer session both variables are set as expected.

**To Reproduce**
Steps to reproduce the behavior:
1. Configure Gnome+Wayland and SANE

```
  hardware.sane = {
    enable = true;
    extraBackends = [ pkgs.epkowa ];
  };

  services.xserver = {
    enable = true;
    layout = "de";
  };

  services.xserver.displayManager.gdm = {
    enable = true;
    wayland = true;
  };
  services.xserver.desktopManager.gnome3.enable = true;
```

2. Login to a Gnome+Wayland session

3. check ``LD_LIBRARY_PATH``
```
$ echo $LD_LIBRARY_PATH
$
```

**Expected behavior**
``LD_LIBRARY_PATH`` should be set like in a GNOME+XServer session:

```
$ echo $LD_LIBRARY_PATH
/nix/store/kyyjfjx4i2vgldbxjn7z6nkr1dxb7c05-sane-config/lib/sane
```

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.45, NixOS, 20.03.2133.8946799e079 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2133.8946799e079"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90201
