From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bonded interface sometimes fails to get an IP address at boot
Date: Thu, 10 Aug 2023 19:20:07 +0000
Message-ID: <248407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248407
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have the following in my configuration.nix:
```nix
  networking.interfaces."enp36s0f0np0".useDHCP = false;
  networking.interfaces."enp36s0f1np1".useDHCP = false;
  networking.interfaces."bond0" = {
    macAddress = "00:11:22:33:44:55";
    useDHCP = true;
  };

  networking.bonds."bond0" = {
    interfaces = [ "enp36s0f0np0" "enp36s0f1np1" ];
    driverOptions = {
      mode = "balance-alb"; # "802.3ad" would be nice but is no longer supported on non-enterprise win11 (dualboot machine)
      xmit_hash_policy = "layer2"; # TODO: upgrade to layer2+3 when switch supports layer3
    };
  };
```

Sometimes, `bond0` ends up stuck with a link-local address at boot. Fixing it is as easy as `sudo ip link set dev bond0 down && sudo ip link set dev bond0 up` but it's still not a great situation. Since it only happens sometimes I wonder if there is some race condition between setting up the bond and the dhcp client?

### Notify maintainers

@Profpatsch 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.8, NixOS, 23.11 (Tapir), 23.11pre511168.5a8e9243812b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - channels(yaniel): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248407
