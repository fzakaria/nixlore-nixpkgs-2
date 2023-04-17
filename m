From: "Wizard160888" <Wizard160888@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Option DefaultBlockIOAccounting= was deprecated
Date: Mon, 17 Apr 2023 14:06:23 +0000
Message-ID: <226649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226649
X-GitHub-Login: Wizard160888
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Option DefaultBlockIOAccounting= was deprecated since systemd 252.
Needs check "cfg.enableUnifiedCgroupHierarchy" for "DefaultIOAccounting" / "DefaultBlockIOAccounting"

/nixos/modules/system/boot/systemd.nix:

```
...
 "systemd/system.conf".text = ''
        [Manager]
        ManagerEnvironment=${lib.concatStringsSep " " (lib.mapAttrsToList (n: v: "${n}=${lib.escapeShellArg v}") cfg.managerEnvironment)}
        ${optionalString config.systemd.enableCgroupAccounting ''
          DefaultCPUAccounting=yes
          DefaultIOAccounting=yes
          DefaultBlockIOAccounting=yes
          DefaultIPAccounting=yes
        ''}
...
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226649
