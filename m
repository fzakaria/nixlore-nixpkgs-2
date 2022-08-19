From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Fri, 19 Aug 2022 17:53:08 +0000
Message-ID: <123725.c1220952532@nixpkgs.nixlore.dev>
In-Reply-To: <123725@nixpkgs.nixlore.dev>
References: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-1220952532
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pschyska Could you share a full config with working bluetooth? And just in case, could you also share your `/boot/config.txt`? I have been unable to get bluetooth working by downgrading kernels or adopting any of the configs in this thread. If I manually run `sudo btattach -B /dev/ttyAMA0 -P bcm -S 3000000`, I can see the adapter with `rfkill`:

```
ID TYPE      DEVICE      SOFT      HARD                                                                                                                        │
 1 bluetooth hci0   unblocked unblocked 
```

but `bluetoothctl power on` still fails with `No default controller available`. I do see these errors in `dmesg` upon running `btattach`:

```
[  525.931400] Bluetooth: hci0: command 0x0c03 tx timeout                                                                                                      │
[  533.995470] Bluetooth: hci0: BCM: Reset failed (-110) 
```

but I do not have the problematic kernel command line params you referenced.
