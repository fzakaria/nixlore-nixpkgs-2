From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd breaks post-boot network because of loading driver without firmware
Date: Fri, 19 Aug 2022 15:03:36 +0000
Message-ID: <186963.c1220784215@nixpkgs.nixlore.dev>
In-Reply-To: <186963@nixpkgs.nixlore.dev>
References: <186963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186963#issuecomment-1220784215
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just saw that in my activation script:
```
# Allow the kernel to find our firmware.
if [ -e /sys/module/firmware_class/parameters/path ]; then
  echo -n "/nix/store/br75p4vmxwf78nsll6513wfhvlasy4sc-firmware/lib/firmware" > /sys/module/firmware_class/parameters/path
fi
```

I'm guessing this path exists in the chroot setup for activation by stage1 but it doesn't exist from the point of view of the kernel which must be looking at the initrd's FS.

If I'm not mistaken, I think there's four solutions:

1. try to make sure nothing is modprobed in the activation script (realistic?, desirable?)
2. load all those firmwares in the initrd (heavy..)
3. make the activation script aware that it is run inside a chroot so it can set `/sys/module/firmware_class/parameters/path` to the correct path, but that means, it needs to be set again after `pivot_root`
4. exec the activation script after `pivot-root`
