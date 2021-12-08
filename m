From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GDM failing to start on boot: white screen, "Please contact a system administrator"
Date: Wed, 08 Dec 2021 06:40:12 +0000
Message-ID: <149539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149539
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

My machine:
* runs NixOS on bc5d68306b40b8522ffb69ba6cff91898c2fbbff
* has a discrete AMD card, and an integrated Intel card
* runs impermanence, with no /var persisted between boots

The machine's relevant config is:
```
{ pkgs, lib, config, ... }:
{
  imports =
    [
      "${nixos-hardware}/common/cpu/intel"
      "${nixos-hardware}/common/gpu/amd"
    ];

    services.xserver = {
      enable = true;
      displayManager.gdm.enable = true;
      displayManager.gdm.debug = true;
      desktopManager.gnome3.enable = true;
    };
}
```
Boot machine.

It fails. Only known workaround is to boot to an earlier generation.

### Expected behavior
I expected the machine to boot GDM and be able to log in to GNOME.

### Screenshots

This is what is displayed at boot, after the usual kernel/systemd logs:

![signal-2021-12-08-173042](https://user-images.githubusercontent.com/61303/145160279-874005ce-3014-4a46-9591-4bd36aebd69c.jpeg)


### Additional context

GDM debug logs: https://pastebin.com/sYvNhmHC

### Notify maintainers
@hedning @jtojnar @dasj19 @maxeaubrey 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: gdm
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/149539
