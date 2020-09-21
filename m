From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: /sys/subsystem subdirectory not created by udev anymore since 20.03
Date: Mon, 21 Sep 2020 11:41:19 +0000
Message-ID: <98386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98386
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
My consul cluster doesn't come up in 20.03, as the following line fails:

https://github.com/NixOS/nixpkgs/blob/54eb2d10184124a8bd6cc01ff815c30aa8aebf35/nixos/modules/services/networking/consul.nix#L19 and consul service forever waits for the device to appear.

(this should really have been caught by a nixos test by the way!)

Digging further; 
https://github.com/systemd/systemd/blob/master/rules.d/99-systemd.rules.in#L39-L49
should be responsible for creating the  `/sys/subsystem` directory; and linking devices there for discoverability. However; it seems  20.03 doesn't do this anymore. . The directory simply doesn't exist anymore..



**To Reproduce**
```
    services.consul = {
      enable = true;
      webUi = true;
      interface = {
        # For now only local
        advertise = "lo";
        bind = "lo";
      };
    };

```

**Expected behavior**
Service comes up.  Instead; the service fails whilst it waits for a non-existent device to come up.


**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@flokli 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98386
