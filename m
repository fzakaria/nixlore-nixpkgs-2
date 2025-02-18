From: "Jeidnx" <Jeidnx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DHCP in initrd does not wait for network device to appear
Date: Tue, 18 Feb 2025 10:15:06 +0000
Message-ID: <98741.c2665181495@nixpkgs.nixlore.dev>
In-Reply-To: <98741@nixpkgs.nixlore.dev>
References: <98741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98741#issuecomment-2665181495
X-GitHub-Login: Jeidnx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered this issue on another arm board (cm3588). Switching to systemd in the initrd with systemd-networkd seemed to solve the issue for me. Just in case i have set the `network-pre.target` to require the net device, like this:
```nix
boot.initrd.systemd.targets.network-pre = {
  requires = [ "sys-subsystem-net-devices-enP4p65s0.device" ];
  after = [ "sys-subsystem-net-devices-enP4p65s0.device" ];
}
```

To get the unit name of the network device, use `systemctl -a -t device`
