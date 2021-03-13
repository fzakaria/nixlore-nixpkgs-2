From: "bramd" <bramd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] brltty: 6.1 -> 6.3; nixos/brltty: use upstream units
Date: Sat, 13 Mar 2021 22:26:30 +0000
Message-ID: <114745.c798795258@nixpkgs.nixlore.dev>
In-Reply-To: <114745@nixpkgs.nixlore.dev>
References: <114745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114745#issuecomment-798795258
X-GitHub-Login: bramd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj OK, first of all the device is showing:

```
[root@nixos:~]# systemctl status dev-ttyUSB0.device
● dev-ttyUSB0.device - USB1.1 UHCI Controller
   Follow: unit currently follows state of sys-devices-pci0000:00-0000:00:11.0-0000:02:00.0-usb1-1\x2d2-1\x2d2.1-1\x2d2.1:1.0-ttyUSB0-tty-ttyUSB0.device
     Loaded: loaded
     Active: active (plugged) since Sat 2021-03-13 22:09:03 CET; 34min ago
     Device: /sys/devices/pci0000:00/0000:00:11.0/0000:02:00.0/usb1/1-2/1-2.1/1-2.1:1.0/ttyUSB0/tty/ttyUSB0
```

The brltty-device@ttyUSB0 unit is present, but doesn't seem to get activated:

```
[root@nixos:~]# systemctl status brltty-device@dev-ttyUSB0
● brltty-device@dev-ttyUSB0.service - Braille Device: dev/ttyUSB0
     Loaded: loaded (/nix/store/i6m6ik31fpc3qap5aln9zq9pabwid80c-brltty-6.3/lib/systemd/system/brltty-device@.service; static)
     Active: inactive (dead)
       Docs: man:brltty(1)
             http://brltty.app/
```

Any ideas what to try next?
