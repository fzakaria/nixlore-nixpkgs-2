From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't mount iphone
Date: Wed, 29 Dec 2021 18:33:55 +0000
Message-ID: <152592.c1002726891@nixpkgs.nixlore.dev>
In-Reply-To: <152592@nixpkgs.nixlore.dev>
References: <152592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152592#issuecomment-1002726891
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the `usbmuxd` service, and I can see an error:

```
$ systemctl status usbmuxd.service 
● usbmuxd.service - usbmuxd
     Loaded: loaded (/etc/systemd/system/usbmuxd.service; enabled; vendor preset: enabled)
     Active: active (running) since Wed 2021-12-29 15:53:46 CET; 3h 38min ago
       Docs: man:usbmuxd(8)
    Process: 1927 ExecStartPre=/nix/store/27855idyr8dkmh0xrzg7jln7a3fa7viy-systemd-249.4/bin/udevadm trigger -s usb -a idVendor=05ac (code=exited, status=0/SUCCESS)
   Main PID: 1969 (usbmuxd)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
      Tasks: 2 (limit: 18965)
     Memory: 1.4M
        CPU: 43.691s
     CGroup: /system.slice/usbmuxd.service
             └─1969 /nix/store/b1kh3dd92kc7snlylv869jbx68k91m9d-usbmuxd-unstable-2021-05-08/bin/usbmuxd -U usbmux -f

déc. 29 15:56:22 bestos usbmuxd[1969]: [15:56:22.494][3] Connected to v2.0 device 2 on location 0x10006 with serial number 7dc35016f7483ab0aa2cbf45f543c7e06278bc5c
déc. 29 15:56:27 bestos usbmuxd[1969]: [15:56:27.500][1] preflight_worker_handle_device_add: ERROR: Could not connect to lockdownd on device 7dc35016f7483ab0aa2cbf45f543c7e06278bc5c, lockdown error -8
déc. 29 16:05:36 bestos usbmuxd[1969]: [16:05:36.868][3] Removed device 2 on location 0x10006
déc. 29 16:05:56 bestos usbmuxd[1969]: [16:05:56.083][3] Connecting to new device on location 0x10009 as ID 3
déc. 29 16:05:56 bestos usbmuxd[1969]: [16:05:56.083][3] Connected to v2.0 device 3 on location 0x10009 with serial number 7dc35016f7483ab0aa2cbf45f543c7e06278bc5c
déc. 29 16:06:01 bestos usbmuxd[1969]: [16:06:01.088][1] preflight_worker_handle_device_add: ERROR: Could not connect to lockdownd on device 7dc35016f7483ab0aa2cbf45f543c7e06278bc5c, lockdown error -8
déc. 29 16:09:23 bestos usbmuxd[1969]: [16:09:23.191][3] Removed device 3 on location 0x10009
déc. 29 16:09:29 bestos usbmuxd[1969]: [16:09:29.007][3] Connecting to new device on location 0x1000a as ID 4
déc. 29 16:09:29 bestos usbmuxd[1969]: [16:09:29.007][3] Connected to v2.0 device 4 on location 0x1000a with serial number 7dc35016f7483ab0aa2cbf45f543c7e06278bc5c
déc. 29 16:09:34 bestos usbmuxd[1969]: [16:09:34.013][1] preflight_worker_handle_device_add: ERROR: Could not connect to lockdownd on device 7dc35016f7483ab0aa2cbf45f543c7e06278bc5c, lockdown error -8
```

@infinisil
