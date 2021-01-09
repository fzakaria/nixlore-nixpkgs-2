From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/{networkd,dhcpcd}: remove udev-settle hack
Date: Sat, 09 Jan 2021 13:38:02 +0000
Message-ID: <107382.c757197988@nixpkgs.nixlore.dev>
In-Reply-To: <107382@nixpkgs.nixlore.dev>
References: <107382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107382#issuecomment-757197988
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli Thank you for the suggestion: there is indeed a problem here. I wrote this small test:
```nix
 {
   rename = {
      name = "RenameInterface";
      machine = { pkgs, ... }: {
        virtualisation.vlans = [ 1 ];
        networking = {
          useNetworkd = networkd;
          useDHCP = false;
        };
        services.udev.extraRules = ''
          SUBSYSTEM=="net", ACTION=="add", DRIVERS=="?*", ATTR{address}=="52:54:00:12:01:01", KERNEL=="eth*", NAME="custom_name"
        '';
      };
      testScript = ''
        machine.succeed("udevadm settle")
        print(machine.succeed("ip link show dev custom_name"))
      '';
    };
}
```
The "scripted" variant works, but the renaming fails when netword is enabled:
 
    systemd-udevd[481]: eth1: Failed to rename network interface 3 from 'eth1' to 'custom_name': Device or resource busy

I'm not sure what this means...
