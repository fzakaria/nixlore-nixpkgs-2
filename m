From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xorg libinput configuration is ignored
Date: Tue, 23 Aug 2022 16:01:10 +0000
Message-ID: <188046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188046
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
At least some options set for services.xserver.libinput are ignored. I have the following in `/etc/nixos/configuration.nix`:
```
  services.xserver.libinput = {
    enable = true;
    touchpad = {
      clickMethod = "clickfinger";
      naturalScrolling = true;
    };
  };
```

but neither of these options appear in `/etc/X11/xorg.conf.d/40-libinput.conf` (`egrep -i 'click|natural' /etc/X11/xorg.conf.d/40-libinput.conf`
 returns nothing).

`man configuration.nix` says that `services.xserver.libinput.touchpad.clickMethod` and `services.xserver.libinput.touchpad.naturalScrolling` are valid options (with the later being a boolean, and the type of the former being 'null or one of "none", "buttonareas", "clickfinger"')

My whole `/etc/X11/xorg.conf.d/40-libinput.conf` file is here: http://ix.io/1TMa

Several people reported the same issue here: https://discourse.nixos.org/t/xorg-libinput-configuration-seems-to-be-ignored/15504 , someone saying it started when upgrading from 21.11 to 22.05

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add configuration for `services.xserver.libinput.touchpad` to `/etc/nixos/configuration.nix`
2. Run `nixos-rebuild switch`

### Expected behavior
The configured options should appear in `/etc/X11/xorg.conf.d/40-libinput.conf`.

### Additional context
Everything in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/hardware/libinput.nix looks okay to me.

### Notify maintainers
There's no meta.maintainers in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/hardware/libinput.nix but @thiagokokada and @dsg22 have touched this recently-ish. Sorry if you're the wrong people to @ 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.60, NixOS, 22.05 (Quokka), 22.05.2609.52527082ea2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - channels(djm): `"home-manager-22.05.tar.gz, nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188046
