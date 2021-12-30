From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't mount iphone
Date: Thu, 30 Dec 2021 05:52:40 +0000
Message-ID: <152592.c1002883271@nixpkgs.nixlore.dev>
In-Reply-To: <152592@nixpkgs.nixlore.dev>
References: <152592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152592#issuecomment-1002883271
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I sometimes get the `lockdownd` error, but restarting `usbmuxd.service` fixes it:

```
~ ❯ sv status usbmuxd                             
● usbmuxd.service - usbmuxd
     Loaded: loaded (/etc/systemd/system/usbmuxd.service; enabled; vendor preset: enabled)
     Active: active (running) since Thu 2021-12-30 01:59:00 PST; 11h ago
       Docs: man:usbmuxd(8)
   Main PID: 813 (usbmuxd)
         IP: 0B in, 0B out
         IO: 5.9M read, 2.6M written
      Tasks: 2 (limit: 10938)
     Memory: 6.7M
        CPU: 8.764s
     CGroup: /system.slice/usbmuxd.service
             └─813 /nix/store/aacw0lpwf859xmr9id53fmhlz2m0ywi4-usbmuxd-unstable-2021-05-08/bin/usbmuxd -U usbmux -f

Dec 30 13:43:58 superfluous usbmuxd[813]: [13:43:58.464][2] Cannot find device entry while removing USB device 0x11575a0 on location 0x40007
Dec 30 13:43:58 superfluous usbmuxd[813]: libusb: error [udev_hotplug_event] ignoring udev action unbind
Dec 30 13:44:03 superfluous usbmuxd[813]: [13:44:03.471][1] preflight_worker_handle_device_add: ERROR: Could not get ProductVersion from device 00008020-001A58582283002E, lockdown error -8
Dec 30 13:45:03 superfluous usbmuxd[813]: [13:45:03.778][3] Connecting to new device on location 0x40008 as ID 2
Dec 30 13:45:03 superfluous usbmuxd[813]: [13:45:03.778][3] Connected to v2.0 device 2 on location 0x40008 with serial number 00008020-001A58582283002E
Dec 30 13:45:06 superfluous usbmuxd[813]: [13:45:06.324][3] Removed device 2 on location 0x40008
Dec 30 13:45:08 superfluous usbmuxd[813]: [13:45:08.784][1] preflight_worker_handle_device_add: ERROR: Could not connect to lockdownd on device 00008020-001A58582283002E, lockdown error -8
Dec 30 13:45:12 superfluous usbmuxd[813]: [13:45:12.479][3] Connecting to new device on location 0x60003 as ID 3
Dec 30 13:45:12 superfluous usbmuxd[813]: [13:45:12.479][3] Connected to v2.0 device 3 on location 0x60003 with serial number 00008020-001A58582283002E
Dec 30 13:45:17 superfluous usbmuxd[813]: [13:45:17.484][1] preflight_worker_handle_device_add: ERROR: Could not connect to lockdownd on device 00008020-001A58582283002E, lockdown error -8

~ took 2s ❯ sv restart usbmuxd                                                                            
==== AUTHENTICATING FOR org.freedesktop.systemd1.manage-units ====
Authentication is required to restart 'usbmuxd.service'.
Authenticating as: fortuneteller2k
Password: 
==== AUTHENTICATION COMPLETE ====

~ took 1m43s ❯ ideviceinfo | rg Product
ProductName: iPhone OS
ProductType: iPhone11,2
ProductVersion: 15.1
ProductionSOC: true
```
