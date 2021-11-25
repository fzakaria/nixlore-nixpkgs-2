From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `cni-plugins` should provide a systemd unit for dhcp pluign daemon
Date: Thu, 25 Nov 2021 21:12:35 +0000
Message-ID: <147415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147415
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dhcp` plugin needs to be running as a daemon for DHCP to work in podman containers.

A dirty unit like this fixes the problem, though I think that a better version of it must be provided by the formula.

```
  systemd.services.cni-dhcp = {
    description = "CNI DHCP Daemon";
    serviceConfig = {
      Type = "simple";
      ExecStartPre = "${pkgs.coreutils.out}/bin/rm -f /run/cni/dhcp.sock";
      ExecStart = "${pkgs.cni-plugins.out}/bin/dhcp daemon";
      ExecStop = "${pkgs.coreutils.out}/bin/rm -f /run/cni/dhcp.sock";
      Restart = "on-failure";
    };
    wantedBy = [ "default.target" ];
  };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147415
