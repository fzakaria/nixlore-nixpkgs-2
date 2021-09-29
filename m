From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The screen backlight of my laptop cannot be changed using nvidia and gnome wayland
Date: Wed, 29 Sep 2021 18:02:48 +0000
Message-ID: <139627.c930416471@nixpkgs.nixlore.dev>
In-Reply-To: <139627@nixpkgs.nixlore.dev>
References: <139627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139627#issuecomment-930416471
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
ls -l /sys/class/backlight
total 0
lrwxrwxrwx 1 root root 0 Sep 30 01:56 nvidia_0 -> ../../devices/pci0000:00/0000:00:01.0/0000:01:00.0/backlight/nvidia_0

cd /sys/class/backlight/nvidia_0 && ls -l
-r--r--r-- 1 root root  4.0K Sep 30 01:57 actual_brightness
-rw-r--r-- 1 root root  4.0K Sep 30 01:57 bl_power
-rw-rw-r-- 1 root video 4.0K Sep 30 01:56 brightness
lrwxrwxrwx 1 root root     0 Sep 30 01:58 device -> ../../../0000:01:00.0
-r--r--r-- 1 root root  4.0K Sep 30 01:56 max_brightness
drwxr-xr-x 2 root root     0 Sep 30 01:57 power
-r--r--r-- 1 root root  4.0K Sep 30 01:57 scale
lrwxrwxrwx 1 root root     0 Sep 30 01:56 subsystem -> ../../../../../../class/backlight
-r--r--r-- 1 root root  4.0K Sep 30 01:56 type
-rw-r--r-- 1 root root  4.0K Sep 30 01:56 uevent
```

I am using systemd on gentoo and `dmesg | grep -i backlight` has no output.

```
$ journalctl -b -0 | grep -i backlight
Sep 30 xx:xx:xx hostname systemd[1]: Created slice Slice /system/systemd-backlight.
Sep 30 xx:xx:xx hostname systemd[1]: Starting Load/Save Screen Backlight Brightness of leds:tpacpi::kbd_backlight...
Sep 30 xx:xx:xx hostname systemd[1]: Finished Load/Save Screen Backlight Brightness of leds:tpacpi::kbd_backlight.
Sep 30 xx:xx:xx hostname systemd[1]: Starting Load/Save Screen Backlight Brightness of backlight:nvidia_0...
Sep 30 xx:xx:xx hostname systemd[1]: Finished Load/Save Screen Backlight Brightness of backlight:nvidia_0.
```
