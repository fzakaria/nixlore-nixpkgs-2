From: "sanderhollaar" <sanderhollaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkd just stops managing my wlan0 after some generation changes
Date: Fri, 19 Jan 2024 05:52:43 +0000
Message-ID: <195777.c1899811542@nixpkgs.nixlore.dev>
In-Reply-To: <195777@nixpkgs.nixlore.dev>
References: <195777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195777#issuecomment-1899811542
X-GitHub-Login: sanderhollaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I sometimes lose ip on wlan0 on my Lenovo Thinkpad P70 after `nixos-rebuild switch --upgrade`
Usually `systemctl iwd restart` and/or `systemctl restart systemd-networkd` solves this. Never gave it much thought.

Configuration snippets, following `nixos https://nixos.org/channels/nixos-unstable-small`

    programs.sway.enable = true;

    networking = {
        useDHCP             =  false;
        useNetworkd         =  true;
        wireless.iwd.enable =  true;
    };

    systemd = {
        network = {
            enable = true;
            networks.wlan0 = {
                matchConfig   = { Name="wlan0"; };
                networkConfig = { DHCP="yes"; };
            };
        };
    };
