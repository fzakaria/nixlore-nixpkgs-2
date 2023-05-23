From: "cptX" <cptX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libmtp 1.1.19 upgrade breaks GVFS mounting (MTP, Android Devices, etc)
Date: Tue, 23 May 2023 14:13:19 +0000
Message-ID: <145824.c1559485360@nixpkgs.nixlore.dev>
In-Reply-To: <145824@nixpkgs.nixlore.dev>
References: <145824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145824#issuecomment-1559485360
X-GitHub-Login: cptX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi I have possible the same issue with Xiaomi Redmi 9T. These are the errors I get in syslog:

`May 23 16:56:19 i7 gvfsd[9121]: PTP_ERROR_IO: failed to open session, trying again after resetting USB interface
May 23 16:56:19 i7 gvfsd[9121]: LIBMTP libusb: Attempt to reset device
May 23 16:56:19 i7 kernel: [ 3011.442049] usb 1-11: reset high-speed USB device number 17 using xhci_hcd
May 23 16:56:20 i7 kernel: [ 3011.718190] usb 1-11: reset high-speed USB device number 17 using xhci_hcd
May 23 16:56:34 i7 gvfsd[9121]: LIBMTP PANIC: failed to open session on second attempt
May 23 16:56:34 i7 kernel: [ 3026.035385] usb 1-11: USB disconnect, device number 17
May 23 16:56:35 i7 gvfsd[9121]: Device 0 (VID=2717 and PID=ff40) is a Xiaomi Mi-2s (id2) (MTP).
May 23 16:56:36 i7 kernel: [ 3027.869938] usb 1-11: new high-speed USB device number 19 using xhci_hcd
May 23 16:56:36 i7 kernel: [ 3028.018914] usb 1-11: New USB device found, idVendor=2717, idProduct=ff10, bcdDevice= 2.23
May 23 16:56:36 i7 kernel: [ 3028.018927] usb 1-11: New USB device strings: Mfr=1, Product=2, SerialNumber=3
May 23 16:56:36 i7 kernel: [ 3028.018934] usb 1-11: Product: Redmi Note 9T
May 23 16:56:36 i7 kernel: [ 3028.018940] usb 1-11: Manufacturer: Xiaomi
May 23 16:56:36 i7 kernel: [ 3028.018944] usb 1-11: SerialNumber: cyl7wszpug8tpfj7
May 23 16:56:36 i7 mtp-probe: checking bus 1, device 19: "/sys/devices/pci0000:00/0000:00:14.0/usb1/1-11"
May 23 16:56:36 i7 mtp-probe: bus: 1, device: 19 was not an MTP device
May 23 16:56:36 i7 mtp-probe: checking bus 1, device 19: "/sys/devices/pci0000:00/0000:00:14.0/usb1/1-11"
May 23 16:56:36 i7 mtp-probe: bus: 1, device: 19 was not an MTP device
May 23 17:00:35 i7 kernel: [ 3266.817063] usb 1-11: USB disconnect, device number 19
May 23 17:00:36 i7 kernel: [ 3267.832859] usb 1-11: new full-speed USB device number 20 using xhci_hcd
May 23 17:00:36 i7 kernel: [ 3267.992139] usb 1-11: not running at top speed; connect to a high speed hub
May 23 17:00:36 i7 kernel: [ 3268.010106] usb 1-11: New USB device found, idVendor=2717, idProduct=ff40, bcdDevice= 2.23
May 23 17:00:36 i7 kernel: [ 3268.010120] usb 1-11: New USB device strings: Mfr=1, Product=2, SerialNumber=3
May 23 17:00:36 i7 kernel: [ 3268.010126] usb 1-11: Product: Redmi Note 9T
May 23 17:00:36 i7 kernel: [ 3268.010132] usb 1-11: Manufacturer: Xiaomi
May 23 17:00:36 i7 kernel: [ 3268.010136] usb 1-11: SerialNumber: cyl7wszpug8tpfj7
May 23 17:00:41 i7 gvfsd[9266]: PTP_ERROR_IO: failed to open session, trying again after resetting USB interface
May 23 17:00:41 i7 gvfsd[9266]: LIBMTP libusb: Attempt to reset device
May 23 17:00:41 i7 kernel: [ 3273.213222] usb 1-11: reset full-speed USB device number 20 using xhci_hcd
May 23 17:00:42 i7 kernel: [ 3273.509323] usb 1-11: reset full-speed USB device number 20 using xhci_hcd
May 23 17:01:42 i7 gvfsd[9266]: LIBMTP PANIC: failed to open session on second attempt
May 23 17:01:43 i7 gvfsd[9266]: Device 0 (VID=2717 and PID=ff40) is a Xiaomi Mi-2s (id2) (MTP).
May 23 17:02:23 i7 gvfsd[9311]: PTP_ERROR_IO: failed to open session, trying again after resetting USB interface
May 23 17:02:23 i7 gvfsd[9311]: LIBMTP libusb: Attempt to reset device
May 23 17:02:23 i7 kernel: [ 3375.346410] usb 1-11: reset full-speed USB device number 20 using xhci_hcd
May 23 17:02:24 i7 kernel: [ 3375.738435] usb 1-11: reset full-speed USB device number 20 using xhci_hcd`

I recently upgraded from LM20.3 to LM21.1 with the hope to solve this but no luck. Any suggestions?
