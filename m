From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nftables module: absorb into firewall module, rename ruleset options
Date: Tue, 22 Feb 2022 22:40:35 +0000
Message-ID: <161428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161428
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem statement

Right now, we have `networking.nftables` and `networking.firewall`.

However, at least since https://github.com/NixOS/nixpkgs/pull/81172 (which got shipped in 21.11) we kinda default to using nftables, and all `ip[6]tables`/`arptables`/`ebtables` invocations essentially only modify `nf_tables` rules under the hood.

This means, most of the things we do in the `nftables` NixOS module should also be done by default, not just if we set `networking.nftables.enable` to true:

```
    boot.blacklistedKernelModules = [ "ip_tables" ];
    environment.systemPackages = [ pkgs.nftables ];
    networking.networkmanager.firewallBackend = mkDefault "nftables";
```

 - It kinda makes sense to blacklist the kernel module.
 - We might want to have the `nft` binary in `$PATH` to be able to see and modify these rules (at least in the cases where we have `iptables` & Co. in `$PATH`).
 - Configuring NetworkManager to use the `nftables` backend also makes sense. [systemd-networkd already does the same](https://github.com/NixOS/nixpkgs/pull/161426).

--

There's an assertion preventing us to enable both the NixOS firewall and the nftables module, as the nftables module also creates a systemd unit that tries to (exclusively) configure all `nf_tables` tables (which is dooned to fail, as there's other things inserting into it, such as systemd-networkd, and [libvirt](https://github.com/NixOS/nixpkgs/issues/88643) (through `iptables-nft`)


## Proposed Fix(es)

 - Absorb the above three config options into the firewall module, and enable them when firewall is enabled
 - Move `networking.nftables.ruleset` and `networking.nftables.rulesetFile` somewhere below `networking.firewall`, with a big fat disclaimer (`lib.warn`?) stating this doesn't compose with the rest of the NixOS firewall, or other things interacting with the firewall, as it exclusively replaces everything whenever restarted.

cc @fpletz @misuzu @andir

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161428
