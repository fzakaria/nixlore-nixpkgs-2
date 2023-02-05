From: "exzombie" <exzombie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd 250.9 causes loopback to lose addresses when resuming from suspend
Date: Sun, 05 Feb 2023 20:04:56 +0000
Message-ID: <214767.c1418252179@nixpkgs.nixlore.dev>
In-Reply-To: <214767@nixpkgs.nixlore.dev>
References: <214767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214767#issuecomment-1418252179
X-GitHub-Login: exzombie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The two machines have very different network configurations. One is a laptop with NetworkManager and several internal networks that I need for development. The other is much simpler, with a static configuration, so that's what I'm quoting below. All I do there is rename the interfaces, although it doesn't work consistently (a separate issue), which is why there's the `wifi`/`wlan0` discrepancy in the current config.

`network.nix`:
```
{ config, pkgs, lib, ... }:

{
  networking.hostName = config.myMachineName;

  boot.extraModulePackages = [ config.boot.kernelPackages.rtl88x2bu ];

  networking.wireless.enable = true;
  networking.wireless.networks = {
    # private stuff
  };

  networking.useDHCP = false;
  networking.interfaces.wlan0.useDHCP = true;

  systemd.network.links."10-wired" = {
    matchConfig.MACAddress = "xx:xx:xx:xx:xx:xx";
    linkConfig.Name = "wired";
  };

  # There is a race with wpa_supplicant. Used to work, but hasn't for months.
  systemd.network.links."10-wifi" = {
    matchConfig.MACAddress = "xx:xx:xx:xx:xx:xx";
    linkConfig.Name = "wifi";
  };

  networking.wireguard.interfaces = {
    wg0 = {
      ips = [ "private" ];
      privateKeyFile = "/etc/secrets/wg-private.key";
      peers = [
        # private stuff
      ];
    };
  };

  networking.firewall.enable = false;

  environment.systemPackages = with pkgs; [
    wireguard-tools
  ];
}
```
Contents of `/etc/systemd/network`:
```
==> 10-wired.link <==
[Match]
MACAddress=xx:xx:xx:xx:xx:xx

[Link]
Name=wired


==> 10-wifi.link <==
[Match]
MACAddress=xx:xx:xx:xx:xx:xx

[Link]
Name=wifi


==> 40-wlan0.network <==
[Match]
Name=wlan0

[Network]
DHCP=yes
IPv6PrivacyExtensions=kernel
```
