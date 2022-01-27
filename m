From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: In some cases, enabling networkd will break in-initrd network
Date: Thu, 27 Jan 2022 18:38:59 +0000
Message-ID: <157034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157034
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm using in-initrd ssh to unlock disks. Previously, my system config was defaulting to the scripted networking and no explicit list of interfaces to DHCP from.

I enabled systemd-networkd on my server configuration, by adding the following block:

```
  # use networkd
  networking.useNetworkd = true;
  networking.useDHCP = false;
  systemd.network.networks = {
    "10-uplink" = {
      matchConfig = {
        Name = "en* eth*";
        Driver = "igb";
      };
      networkConfig.IPv6AcceptRA = false;
      address = [
        "xxx.xxx.xxx.xxx/32"
        "2a01:4f8:xxxx:xxxx::1/128"
      ];
      routes = [
        {
          routeConfig = {
            Gateway = "xxx.xxx.xxx.xxx";
            GatewayOnLink = true;
          };
        }
        {
          routeConfig = {
            Gateway = "fe80::1";
            GatewayOnLink = true;
          };
        }
      ];
    };
  };
```

I switched my system to this config, verified everything came up properly, and rebooted.

I noticed the in-initrd networking "stack" didn't come up. It didn't explicitly configure the addresses, and didn't do DHCP either.

This was a bit surprising.

Digging into `nixos/modules/system/boot/initrd-network.nix`, I remembered the following two lines:

```
  dhcpInterfaces = lib.attrNames (lib.filterAttrs (iface: v: v.useDHCP == true) (config.networking.interfaces or {}));
  doDhcp = config.networking.useDHCP || dhcpInterfaces != [];
```

Essentially, because we don't enable dhcp via the `networking.useDHCP` or `networking.interfaces.*.useDHCP` knobs, in-initrd dhcp is disabled, and as network configuration is set via `systemd.network.networks`, the in-initrd networking stack can't configure anything.

As a workaround, I dropped a dummy `networking.interfaces.enp195s0.useDHCP = true;` in my config, which is not pretty and very generic, but at least causes the in-initrd network stack to still do DHCP.

I feel like we should probably log a warning if no DHCP is enabled, no addresses configured, but `boot.initrd.network.enable` set to true.

In-initrd systemd (https://github.com/NixOS/nixpkgs/issues/72401) should probably fix this as well, as we could also run networkd in there.

(cc @Mic92 @kirelagin @ElvishJerricco @andir )

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157034
