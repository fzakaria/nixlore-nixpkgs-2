From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.tempAddresses = "disabled" and networking.networkmanager
Date: Sat, 25 Sep 2021 16:13:21 +0000
Message-ID: <139306.c927143243@nixpkgs.nixlore.dev>
In-Reply-To: <139306@nixpkgs.nixlore.dev>
References: <139306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139306#issuecomment-927143243
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


i have not applied the changes but i get ```systemd-udevd[228394]: usb0: Process '/nix/store/1flh34xxg9q3fpc88xyp2qynxpkfg8py-bash-4.4-p23/bin/sh -c 'echo 2 > /proc/sys/net/ipv6/conf/usb0/use_tempaddr'' failed with exit code 1.```

which is because usb0 gets renamed to enp42s0f3u2
`udevadm monitor --property` + replug

```
UDEV  [13018.425478] move     /devices/pci0000:00/0000:00:01.2/0000:20:00.0/0000:21:08.0/0000:2a:00.3/usb3/3-2/3-2:1.0/net/enp42s0f3u2 (net)
ACTION=move
DEVPATH=/devices/pci0000:00/0000:00:01.2/0000:20:00.0/0000:21:08.0/0000:2a:00.3/usb3/3-2/3-2:1.0/net/enp42s0f3u2
SUBSYSTEM=net
DEVPATH_OLD=/devices/pci0000:00/0000:00:01.2/0000:20:00.0/0000:21:08.0/0000:2a:00.3/usb3/3-2/3-2:1.0/net/usb0
INTERFACE=enp42s0f3u2
```

so maybe the solution is to run the command on `ACTION=move` as well

EDIT: this shouldn't be the issue
