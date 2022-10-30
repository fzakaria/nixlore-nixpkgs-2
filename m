From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS containers ignore macAddress settings for virtual interfaces if systemd is not used
Date: Sun, 30 Oct 2022 11:09:36 +0000
Message-ID: <198636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198636
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

macAddress settings are being ingored in a container with config like: 

```nix
{ config, pkgs, lib, ... }:

{
  containers.test = {
    autoStart = true;
    privateNetwork = true;
    hostBridge = "br0";

    extraVeths = {
      "vb-test" = {
        hostBridge = "br1";
      };
    };

    config = { config, pkgs, ... }: {
      networking = {
        interfaces.eth0.useDHCP = true;
        interfaces.eth0.macAddress = "00:16:3e:4c:aa:aa";
        interfaces.vb-test.useDHCP = false;
        interfaces.vb-test.macAddress = "00:16:3e:4c:aa:bb";
      };

      system.stateVersion = "22.11";
    };
  };
}
```

It works with `systemd-networkd` though.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198636
