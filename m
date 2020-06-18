From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Declaratively configure LXC containers
Date: Thu, 18 Jun 2020 19:55:48 +0000
Message-ID: <91058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91058
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It would be great to be able to declaratively configure LXC containers, like NixOS or docker containers.

Right now it has to be done manually.

```
  virtualisation.lxc = {
    enable = true;
    lxcfs.enable = true;
    defaultConfig = "lxc.include = ${pkgs.lxcfs}/share/lxc/config/common.conf.d/00-lxcfs.conf";
  };
  virtualisation.lxd.enable = true;
```

```
[root@nixos:~]# lxd init
[root@nixos:~]# nix-env -f https://github.com/nix-community/nixos-generators/archive/master.tar.gz -i
[root@nixos:~]# export CONF=/root/nixos-config/machines/minimal-container/configuration.nix
[root@nixos:~]# lxc image import $(nixos-generate -f lxc-metadata -c $CONF) $(nixos-generate -f lxc -c $CONF) --alias minimal
[root@nixos:~]# lxc launch minimal minimal-1
```

cc maintainer @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91058
