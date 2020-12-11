From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wait_for_window() only works when running X as root, which is discouraged
Date: Fri, 11 Dec 2020 21:31:03 +0000
Message-ID: <106685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106685
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`wait_for_window()` and `get_window_names()` in `nixos/lib/test-driver/test-driver.py` only work when X is running as root.  Running X as root is widely discouraged (even though several tests do this using `nixos/tests/common/auto.nix`, which has to disable lightdm's specific guard against running as root to allow this).

The problem seems to be finding XAUTHORITY.

**To Reproduce**
Steps to reproduce the behavior:
1. Make repro.nix:

        import <nixpkgs/nixos/tests/make-test-python.nix> {
          machine = {
            services.xserver = {
              enable = true;
              desktopManager.gnome3.enable = true;
              displayManager.autoLogin = {
                enable = true;
                user = "alice";
              };
            };
            users.users.alice.isNormalUser = true;
            virtualisation.memorySize = "2G";
          };
          testScript = ''
            machine.wait_for_window("GNOME Shell")
          '';
        } { }

2. Run `nix-build repro.nix`

**Expected behavior**
The test should pass.

**Actual behavior**

    ...
    machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
    machine # No protocol specified
    machine # xwininfo: error: unable to open display ":0.0"
    (0.03 seconds)
    machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
    machine # No protocol specified
    machine # xwininfo: error: unable to open display ":0.0"
    (0.03 seconds)
    machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
    machine # No protocol specified
    machine # xwininfo: error: unable to open display ":0.0"
    (0.04 seconds)
    ...

**Additional context**
There appears to be a great deal of variation in where XAUTHORITY ends up, so hard-coding something in the test driver isn't feasible.  Some examples:

    lightdm     XAUTHORITY=/home/alice/.Xauthority
    sddm        XAUTHORITY=/home/alice/.Xauthority
    gdm-xorg    XAUTHORITY=/run/user/1000/gdm/Xauthority
    gdm-wayland XAUTHORITY=/run/user/1000/.mutter-Xwaylandauth.PX9OV0
    gdm-wayland XAUTHORITY=/run/user/1000/.mutter-Xwaylandauth.FUUEV0

gdm-wayland's path is different every run.

**Notify maintainers**
@pbogdan who explained the problem in https://github.com/NixOS/nixpkgs/issues/37642
@xeji who added allow-root-login in 5f72169b03756c147fe9c961beeaa5199bc440f1
@adisbladis who added XAUTHORITY user-systemd import in 40f402cf653db5c9a3c8a704b25f9437e40fc033
Eelco introduced waitForWindow in 5cc99487cbe337072f69ef3cd8b58c3f1aa16bcc way back in 2010.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.78, NixOS, 20.09.20201209.65c9cc7 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201201_5a6ddb3`
 - channels(root): `"nixos-19.09.1977.1dadefec574, nixos2003-20.03.2788.2a403c94766, nixos2009-20.09.2016.19db3e5ea27, nixos-hardware-89c4ddb0e60e, nixos-unstable-20.03pre211190.a21c2fa3ea2, scottworley.com_private-nixpkgs.git-1-dd6e53370c47"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106685
