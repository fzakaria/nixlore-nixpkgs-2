From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support more network interface types in systemd-initrd
Date: Fri, 25 Aug 2023 15:17:05 +0000
Message-ID: <251388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251388
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{
  boot.initrd.systemd.enable = true;
  boot.initrd.network.enable = true;
}
```

With systemd-initrd and initrd networking enabled, we can use `networking.interfaces` to automatically configure interfaces in stage 1. Some network configuration that we support in a fully booted system is not supported in stage 1, however:

- [x] `networking.bridges` ([#251290](https://github.com/NixOS/nixpkgs/pull/251290))
- [ ] `networking.bonds`
- [ ] `networking.macvlans`
- [ ] `networking.fooOverUDP`
- [ ] `networking.sits`
- [ ] `networking.greTunnels`
- [x] `networking.vlans` ([#251290](https://github.com/NixOS/nixpkgs/pull/251290))

At least some of these can be supported without much difficulty.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251388
