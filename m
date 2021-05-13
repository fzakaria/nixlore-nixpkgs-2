From: "Tchekda" <Tchekda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Disable wg-quick service at startup.
Date: Thu, 13 May 2021 22:28:31 +0000
Message-ID: <122910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122910
X-GitHub-Login: Tchekda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
There is currently no way to disable a `wg-quick` service at startup.
I have even tried manual override but the service is still symlinked to `multi-user.target.wants`
`Failed to disable unit: File /etc/systemd/system/multi-user.target.wants/wg-quick-wg0.service: Read-only file system`
```nix
systemd = {
  services.wg-quick-wg0.wantedBy = [ "" ];
};
``` 


**To Reproduce**
Steps to reproduce the behavior:
1. Create a `wg-quick` tunnel on NixOS 20.09
2. Try to disable it at startup `sudo systemctl disable wg-quick-wg0.service `

**Expected behavior**
Either have a config option to disable it at boot, or have the ability to disable it through systemd

**Additional context**
The current solution if to override the whole [wq-quick](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/wg-quick.nix) just to disable this option

**Notify maintainers**
@exi @bkchr 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.16, NixOS, 20.09.4025.dc326c78a93 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(tchekda): `"home-manager-20.09, nixpkgs-21.05pre286634.9775b39fd45, unstable-21.05pre285574.8e4fe32876c"`
 - channels(root): `"nixos-20.09.4025.dc326c78a93, home-manager-20.09"`
 - nixpkgs: `/home/tchekda/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: `systemd.services.wg-quick-${name}.wantedBy`
# a list of nixos modules affected by the problem
module: `wg-quick`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122910
