From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tinc: Add `notify` option to make the systemd service of type "notify"
Date: Tue, 05 Sep 2023 19:06:25 +0000
Message-ID: <253496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253496
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This makes tinc more practical to use, when writing systemd units that shall start once the VPN is up.

Example:
```
    environment.etc."tinc-${cfg.vpnNetworkName}-tincUp" = {
      target = "tinc/${cfg.vpnNetworkName}/tinc-up";
      # Note $INTERFACE is a magic tinc keyword.
      text = ''
        #!/bin/sh
        ${pkgs.nettools}/bin/ifconfig $INTERFACE ${cfg.vpnIPAddress} netmask 255.255.0.0
        ${pkgs.systemd}/bin/systemd-notify --ready
      '';
      mode = "0555";
    };
```
Note I'm no longer using `tinc` currently in production, but switched to `nebula`, so this PR is just upstreaming for other Nebula users.

## Things done

- [x] Tested this off-by-default option over a couple years in my production infrastructure.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

CC NixOS service maintainers @minijackson @mic92

---
GitHub: https://github.com/NixOS/nixpkgs/pull/253496
base-commit: 965a12af3686c597c74e346f7c3876255392d8f2
