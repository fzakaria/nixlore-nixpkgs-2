From: "sagar-chandarana" <sagar-chandarana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enhancement: Support `wakeOnLan` types other than only `magic`
Date: Wed, 13 Sep 2023 11:40:43 +0000
Message-ID: <254935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254935
X-GitHub-Login: sagar-chandarana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Problem

Currently when `wakeOnLan.enable` is `true` for an interface, it automatically sets it to `magic`. The line which sets it is at - 

https://github.com/NixOS/nixpkgs/blob/c7c67e73ce786295edba79a52dc9de2199cdcd94/nixos/modules/tasks/network-interfaces-scripted.nix#L65

Currently there's no way to set it to another value, like `unicast`, `multicast`, etc. Earlier this was possible with `wakeonlan` service, which was removed in favor of this boolean on network interfaces.

Instead, I use a custom service for my current setup

```
systemd.services.wakeonnlan = {
    description = "Enable unicast wake on lan for eth0";
    after = [ "network.target" ];
    serviceConfig = {
      Type = "simple";
      RemainAfterExit = "true";
      ExecStart = "${pkgs.ethtool}/sbin/ethtool -s eth0 wol u";
    };
    wantedBy = [ "default.target" ];
  };
```

### Proposal

Add a `type` option along with `enable`, which by default could be `magic`, but allows other values to be set.

https://github.com/NixOS/nixpkgs/blob/033d8e7dabdc9461b5e5e978cea141e1eed843a8/nixos/modules/tasks/network-interfaces.nix#L324C1-L331

---
GitHub: https://github.com/NixOS/nixpkgs/issues/254935
