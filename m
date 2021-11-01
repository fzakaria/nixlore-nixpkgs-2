From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tinc: Add `notify` option to make the systemd service of type "notify"
Date: Mon, 01 Nov 2021 14:07:41 +0000
Message-ID: <144118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144118
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

In our production setup of `tinc`, it is desirable to make other systemd services only start once the VPN is up.

This is possible with the added option, and a `tincUp` script like the following (**Edit:** better script in https://github.com/NixOS/nixpkgs/pull/144118#issuecomment-956406822):
```nix
    environment.etc."tinc-${cfg.vpnNetworkName}-tincUp" = mkIf cfg.enable {
      target = "tinc/${cfg.vpnNetworkName}/tinc-up";
      # Note $INTERFACE is a magic tinc keyword.
      text = ''
        #!/bin/sh
        ${pkgs.nettools}/bin/ifconfig $INTERFACE ${cfg.vpnIPAddress} netmask 255.255.0.0
        ${pkgs.systemd}/bin/systemd-notify --ready
        # Have to sleep here because systemd cannot act on notify messages
        # if the sending process (this script) has exited;
        # see section `NotifyAccess=` from
        #   https://www.freedesktop.org/software/systemd/man/systemd.service.html
        # Of course this is racy, but 100ms should be enough for
        # systemd to process the notification.
        sleep 0.1
      '';
      mode = "0555";
    };
```
~As shown by the comment, the `systemd-notify` approach using UDP isn't perfect, because it's inherently racy.
However, that's not an argument against having this option, as it is still the best operational setup available today.~ Solved in https://github.com/NixOS/nixpkgs/pull/144118#issuecomment-956406822.

###### Things done

- service-only, off-by-default change
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

CC recent tinc service contirbutors @tomberek @lheckemann @minijackson @Mic92 @erictapen @volth

---
GitHub: https://github.com/NixOS/nixpkgs/pull/144118
base-commit: 97ec5b4c089d3d6636e2292c3ecf3e24913bb0af
