From: "snicket2100" <snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing container name validation can result in unstartable containers
Date: Thu, 31 Dec 2020 17:43:36 +0000
Message-ID: <108065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108065
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Container names get translated to machine names, even though it's possible to declare a container under a name which is not a valid machine name.

**To Reproduce**
Steps to reproduce the behavior:
1. Declare a container as follows:
```
containers.postgresql_12 = {
    config =
      { config, pkgs, ... }:
      { services.postgresql.enable = true;
        services.postgresql.package = pkgs.postgresql_12;
        system.stateVersion = "17.03";
      };
  };
```
2. Try to start it using `systemctl start container@postgresql_12.service`.
3 .Container fails to start. Error message in `journalctl` is `postgresql_12[1103]: Invalid machine name: postgresql_12.`.

**Expected behavior**
Validation gets applied. Above container declaration fails to build.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.85, NixOS, 20.09.2405.e065200fc90 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(chief): `"nixos-unstable-20.09pre228622.029a5de0839"`
 - channels(root): `"nixos-20.09.2405.e065200fc90"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
attribute: containers
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108065
