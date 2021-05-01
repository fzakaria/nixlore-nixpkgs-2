From: "johnjameswhitman" <johnjameswhitman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networking.wlanInterfaces.<name>.mac sets wrong device
Date: Sat, 01 May 2021 14:16:29 +0000
Message-ID: <121398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121398
X-GitHub-Login: johnjameswhitman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been playing with setting up an AP on NixOS and noticed you can conveniently use `networking.wlanInterfaces` to create virtual/sub-interfaces on a wireless NIC to handle multiple SSIDs and/or use a NIC in dual-mode client+AP (side note: [this discourse discussion has some good examples](https://discourse.nixos.org/t/nixos-access-point-via-hostapd/1060)).

When using a config like below that attempts to set the sub-interfaces' MAC addresses, I was getting really inconsistent MAC's:

```nix
  # Original MAC like "04:11:22:33:44:a3";
  networking.wlanInterfaces = {
    wap0v0 = { device = "wlp5s0"; mac = "06:11:22:33:44:a0"; };
    wap0v20 = { device = "wlp5s0"; mac = "06:11:22:33:44:a1"; };
    wap0v21 = { device = "wlp5s0"; mac = "06:11:22:33:44:a2"; };
  };
```

After switching to the config and running `ip a`, then I'd see one of the lower three sub-interfaces' MAC's assigned to the main device (i.e. `wlp5s0`), and the sub-interfaces wouldn't have the desired MAC. From looking at the source for the module in [`nixos/modules/tasks/network-interfaces.nix`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/tasks/network-interfaces.nix#L1263) it seems like this and surrounding lines in `newInterfaceScript` are adjusting the main interface, not the sub-interface being created:
```nix
${optionalString (new.mac != null) "${pkgs.iproute2}/bin/ip link set dev ${device} address ${new.mac}"}
```

I forked the repo and have a test fix working [here](https://github.com/johnjameswhitman/nixpkgs/commit/e8986cad839bba89310736193d968b3063de2eba). It seems like this corner of `network-interfaces.nix` hasn't been touched in a long time, so I'm not sure if the existing behavior is a bug or intended (FWIW, the four lines in question seem like a copy/paste from `curInterfaceScript` which seems intended operate on the main interface).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121398
