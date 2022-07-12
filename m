From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager doesn't start up automatically when NetworkManager-wait-online is disabled
Date: Tue, 12 Jul 2022 20:22:15 +0000
Message-ID: <181237.c1182465946@nixpkgs.nixlore.dev>
In-Reply-To: <181237@nixpkgs.nixlore.dev>
References: <181237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181237#issuecomment-1182465946
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> send your configuration file and test removing the disabling of wait-online

Enabling `systemd.services.NetworkManager-wait-online.enable` makes it work, but my system used to work with the service disabled for months without any issue.
Also, the error in the system journal persists anyway.
My config is pretty huge and in multiple files, but this is everything related to networking:
```
 networking = {
    useDHCP = false; # Deprecated, so set to false.
    nameservers = [
      "2a10:50c0::ad1:ff"
      "2a10:50c0::ad2:ff"
      "94.140.14.14"
      "94.140.15.15"
    ];
  };
  networking = {
    networkmanager = {
      enable = true;
      wifi.macAddress = "random";
    };
    firewall.trustedInterfaces = [ "enp8s0" ];
  };
    systemd.services.NetworkManager-wait-online.enable = false;
```
