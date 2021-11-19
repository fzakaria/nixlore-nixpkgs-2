From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libmtp 1.1.19 upgrade breaks GVFS mounting (MTP, Android Devices, etc)
Date: Fri, 19 Nov 2021 19:25:37 +0000
Message-ID: <145824.c974346703@nixpkgs.nixlore.dev>
In-Reply-To: <145824@nixpkgs.nixlore.dev>
References: <145824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145824#issuecomment-974346703
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that MTP does not work anymore.

The device is not correctly recognized:

```
[Fri Nov 19 19:47:11 2021] usb 1-7: new high-speed USB device number 6 using xhci_hcd
[Fri Nov 19 19:47:11 2021] usb 1-7: device descriptor read/all, error -71
[Fri Nov 19 19:47:11 2021] usb 1-7: new high-speed USB device number 7 using xhci_hcd
[Fri Nov 19 19:47:11 2021] usb 1-7: device descriptor read/all, error -71
[Fri Nov 19 19:47:11 2021] usb usb1-port7: attempt power cycle
[Fri Nov 19 19:47:12 2021] usb 1-7: new high-speed USB device number 8 using xhci_hcd
[Fri Nov 19 19:47:12 2021] usb 1-7: string descriptor 0 read error: -71
[Fri Nov 19 19:47:12 2021] usb 1-7: New USB device found, idVendor=2717, idProduct=ff40, bcdDevice= 3.18
[Fri Nov 19 19:47:12 2021] usb 1-7: New USB device strings: Mfr=1, Product=2, SerialNumber=3
[Fri Nov 19 19:47:38 2021] usb 1-7: USB disconnect, device number 8
[Fri Nov 19 19:47:39 2021] usb 1-7: new high-speed USB device number 9 using xhci_hcd
[Fri Nov 19 19:47:39 2021] usb 1-7: New USB device found, idVendor=2717, idProduct=ff40, bcdDevice= 3.18
[Fri Nov 19 19:47:39 2021] usb 1-7: New USB device strings: Mfr=1, Product=2, SerialNumber=3
[Fri Nov 19 19:47:39 2021] usb 1-7: Product: Android
[Fri Nov 19 19:47:39 2021] usb 1-7: Manufacturer: Android
[Fri Nov 19 19:47:39 2021] usb 1-7: SerialNumber: ******
[Fri Nov 19 19:47:39 2021] usb 1-7: can't set config #1, error -71
```
(reconnecting and reboot does not solve this)

Here it looks normal:

```
[root@gaming:~]# lsusb 
Bus 002 Device 001: ID 1d6b:0003 Linux Foundation 3.0 root hub
Bus 001 Device 019: ID 2717:ff40 Xiaomi Inc. Mi/Redmi series (MTP)
Bus 001 Device 005: ID 046d:c08f Logitech, Inc. G403 HERO Gaming Mouse
Bus 001 Device 004: ID feed:1307 ZSA Ergodox EZ
Bus 001 Device 003: ID 0a12:0001 Cambridge Silicon Radio, Ltd Bluetooth Dongle (HCI mode)
Bus 001 Device 002: ID 046d:08b2 Logitech, Inc. QuickCam Pro 4000
Bus 001 Device 001: ID 1d6b:0002 Linux Foundation 2.0 root hub
```

And here are also a lot of errors:

```
[davidak@gaming:~]$ mtp-detect
libmtp version: 1.1.19

Listing raw device(s)
Device 0 (VID=2717 and PID=ff40) is a Xiaomi Mi-2s (id2) (MTP).
   Found 1 device(s):
   Xiaomi: Mi-2s (id2) (MTP) (2717:ff40) @ bus 1, dev 19
Attempting to connect device(s)
Android device detected, assigning default bug flags
LIBMTP PANIC: could not inspect object property description 0x3001!
LIBMTP PANIC: could not inspect object property description 0x3004!
LIBMTP PANIC: could not inspect object property description 0x3005!
LIBMTP PANIC: could not inspect object property description 0x3008!
LIBMTP PANIC: could not inspect object property description 0x3009!
LIBMTP PANIC: could not inspect object property description 0x300b!
LIBMTP PANIC: could not inspect object property description 0x3801!
LIBMTP PANIC: could not inspect object property description 0x3802!
LIBMTP PANIC: could not inspect object property description 0xb902!
LIBMTP PANIC: could not inspect object property description 0xb903!
LIBMTP PANIC: could not inspect object property description 0xb982!
LIBMTP PANIC: could not inspect object property description 0xb983!
Error 7: Unable to read Maximum Battery Level for this device even though the device supposedly supports this functionality
Error 1: Get Storage information failed.
USB low-level info:
   bcdUSB: 512
   bDeviceClass: 0
   bDeviceSubClass: 0
   bDeviceProtocol: 0
   idVendor: 2717
   idProduct: ff40
   IN endpoint maxpacket: 512 bytes
   OUT endpoint maxpacket: 512 bytes
   Raw device info:
      Bus location: 1
      Device number: 19
      Device entry info:
         Vendor: Xiaomi
         Vendor id: 0x2717
         Product: Mi-2s (id2) (MTP)
         Vendor id: 0xff40
         Device flags: 0x18008106
Device info:
   Manufacturer: Xiaomi
   Model: Redmi Note 4
   Device version: 1.0
   Serial number: ******
   Vendor extension ID: 0x00000006
   Vendor extension description: microsoft.com: 1.0; android.com: 1.0;
   Detected object size: 64 bits
   Extensions:
        microsoft.com: 1.0
        android.com: 1.0
Supported operations:
   1001: Get device info
   1002: Open session
   1003: Close session
   1004: Get storage IDs
   1005: Get storage info
   1006: Get number of objects
   1007: Get object handles
   1008: Get object info
   1009: Get object
   100a: Get thumbnail
   100b: Delete object
   100c: Send object info
   100d: Send object
   1010: Reset device
   1014: Get device property description
   1015: Get device property value
   1016: Set device property value
   1017: Reset device property value
   101b: Get partial object
   9801: Get object properties supported
   9802: Get object property description
   9803: Get object property value
   9804: Set object property value
   9805: Get object property list
   9810: Get object references
   9811: Set object references
   95c1: Get Partial Object (64bit Offset)
   95c2: Send Partial Object
   95c3: Truncate Object
   95c4: Begin Edit Object
   95c5: End Edit Object
Events supported:
   0x4002: ObjectAdded
   0x4003: ObjectRemoved
   0x4004: StoreAdded
   0x4005: StoreRemoved
   0x4006: DevicePropChanged
Device Properties Supported:
   0xd401: Synchronization Partner
   0xd402: Friendly Device Name
   0x5003: Image Size
   0x5001: Battery Level
   0xd407: Perceived Device Type
Playable File (Object) Types and Object Properties Supported:
   3000: Undefined Type
   3001: Association/Directory
      dc01: Storage ID UINT32 data type ANY 32BIT VALUE form READ ONLY GROUP 0x0
      dc02: Object Format UINT16 data type ANY 16BIT VALUE form READ ONLY GROUP 0x0
      dc03: Protection Status UINT16 data type ANY 16BIT VALUE form READ ONLY GROUP 0x0
      dc04: Object Size UINT64 data type READ ONLY GROUP 0x0
      dc07: Object File Name STRING data type GET/SET GROUP 0x0
      dc09: Date Modified STRING data type DATETIME FORM ((null)) READ ONLY GROUP 0x0
      dc0b: Parent Object UINT32 data type ANY 32BIT VALUE form READ ONLY GROUP 0x0
      dc41: Persistant Unique Object Identifier   3004: Text
   3005: HTML
   3008: MS Wave
   3009: MP3
   300b: MPEG
      dc01: Storage ID UINT32 data type ANY 32BIT VALUE form READ ONLY GROUP 0x0
      dc02: Object Format UINT16 data type ANY 16BIT VALUE form READ ONLY GROUP 0x0
      dc03: Protection Status UINT16 data type ANY 16BIT VALUE form READ ONLY GROUP 0x0
      dc04: Object Size UINT64 data type READ ONLY GROUP 0x0
      dc07: Object File Name STRING data type GET/SET GROUP 0x0
      dc09: Date Modified STRING data type DATETIME FORM ((null)) READ ONLY GROUP 0x0
      dc0b: Parent Object UINT32 data type ANY 32BIT VALUE form READ ONLY GROUP 0x0
      dc41: Persistant Unique Object Identifier   3801: JPEG
   3802: TIFF EP
   3804: BMP
   3807: GIF
   3808: JFIF
   380b: PNG
      dc01: Storage ID UINT32 data type ANY 32BIT VALUE form READ ONLY GROUP 0x0
      dc02: Object Format UINT16 data type ANY 16BIT VALUE form READ ONLY GROUP 0x0
      dc03: Protection Status UINT16 data type ANY 16BIT VALUE form READ ONLY GROUP 0x0
      dc04: Object Size UINT64 data type READ ONLY GROUP 0x0
      dc07: Object File Name STRING data type GET/SET GROUP 0x0
      dc09: Date Modified   380d: TIFF
   b901: WMA
   b902: OGG
   b903: AAC
      dc01: Storage ID UINT32 data type ANY 32BIT VALUE form READ ONLY GROUP 0x0
      dc02: Object Format UINT16 data type ANY 16BIT VALUE form READ ONLY GROUP 0x0
      dc03: Protection Status UINT16 data type ANY 16BIT VALUE form READ ONLY GROUP 0x0
      dc04: Object Size UINT64 data type READ ONLY GROUP 0x0
      dc07: Object File Name STRING data type GET/SET GROUP 0x0
      dc09: Date Modified STRING data type DATETIME FORM ((null)) READ ONLY GROUP 0x0
      dc0b: Parent Object   b982: MP4
   b983: MP2
   b984: 3GP
   ba05: Abstract Audio Video Playlist
   ba10: WPL Playlist
   ba11: M3U Playlist
   ba14: PLS Playlist
   ba82: XMLDocument
   b906: FLAC
   3811: DNG
   3812: Unknown(3812)
      dc01: Storage ID UINT32 data type ANY 32BIT VALUE form READ ONLY GROUP 0x0
      dc02: Object Format UINT16 data type ANY 16BIT VALUE form READ ONLY GROUP 0x0
      dc03: Protection Status UINT16 data type ANY 16BIT VALUE form READ ONLY GROUP 0x0
      dc04: Object SizeSpecial directories:
   Default music folder: 0xffffffff
   Default playlist folder: 0xffffffff
   Default picture folder: 0xffffffff
   Default video folder: 0xffffffff
   Default organizer folder: 0xffffffff
   Default zencast folder: 0xffffffff
   Default album folder: 0xffffffff
   Default text folder: 0xffffffff
MTP-specific device properties:
   Friendly name: (NULL)
   Synchronization partner: (NULL)
libmtp supported (playable) filetypes:
   Folder
   Text file
   HTML file
   RIFF WAVE file
   ISO MPEG-1 Audio Layer 3
   MPEG video stream
   JPEG file
   BMP bitmap file
   GIF bitmap file
   JFIF file
   Portable Network Graphics
   TIFF bitmap file
   Microsoft Windows Media Audio
   Ogg container format
   Advanced Audio Coding (AAC)/MPEG-2 Part 7/MPEG-4 Part 3
   MPEG-4 Part 14 Container Format (Audio+Video Emphasis)
   ISO MPEG-1 Audio Layer 2
   Abstract Playlist file
   XML file
   Free Lossless Audio Codec (FLAC)
ERROR: Could not close session!
inep: usb_get_endpoint_status(): Resource temporarily unavailable
outep: usb_get_endpoint_status(): Resource temporarily unavailable
OK.
```

I tried with the old version and also got similar issues:

```
[davidak@gaming:~]$ nix run -f channel:nixos-21.05 libmtp
[38 copied (86.6 MiB), 36.2 MiB DL]

[davidak@gaming:~]$ mtp-detect
libmtp version: 1.1.18

Listing raw device(s)
Device 0 (VID=2717 and PID=ff40) is a Xiaomi Mi-2s (id2) (MTP).
   Found 1 device(s):
   Xiaomi: Mi-2s (id2) (MTP) (2717:ff40) @ bus 1, dev 19
Attempting to connect device(s)
PTP_ERROR_IO: failed to open session, trying again after resetting USB interface
LIBMTP libusb: Attempt to reset device
LIBMTP PANIC: failed to open session on second attempt
Unable to open raw device 0
OK.

[davidak@gaming:~]$ mtp-detect
libmtp version: 1.1.18

Listing raw device(s)
Device 0 (VID=2717 and PID=ff40) is a Xiaomi Mi-2s (id2) (MTP).
   Found 1 device(s):
   Xiaomi: Mi-2s (id2) (MTP) (2717:ff40) @ bus 1, dev 19
Attempting to connect device(s)
LIBMTP PANIC: Unable to read device information on device 19 on bus 1, trying to continueUnable to open raw device 0
OK.

[davidak@gaming:~]$ mtp-detect
libmtp version: 1.1.18

Listing raw device(s)
Device 0 (VID=2717 and PID=ff40) is a Xiaomi Mi-2s (id2) (MTP).
   Found 1 device(s):
   Xiaomi: Mi-2s (id2) (MTP) (2717:ff40) @ bus 1, dev 20
Attempting to connect device(s)
Android device detected, assigning default bug flags
LIBMTP PANIC: could not inspect object property description 0x3001!
LIBMTP PANIC: could not inspect object property description 0x3004!
LIBMTP PANIC: could not inspect object property description 0x3804!
LIBMTP PANIC: could not inspect object property description 0x3807!
LIBMTP PANIC: could not inspect object property description 0x3808!
LIBMTP PANIC: could not inspect object property description 0xb982!
LIBMTP PANIC: could not inspect object property description 0xb983!
LIBMTP PANIC: could not inspect object property description 0xb984!
LIBMTP PANIC: could not inspect object property description 0xba05!
LIBMTP PANIC: could not inspect object property description 0xba82!
LIBMTP PANIC: could not inspect object property description 0xb906!
LIBMTP PANIC: could not inspect object property description 0x3811!
LIBMTP PANIC: could not inspect object property description 0x3812!
Error 7: Unable to read Maximum Battery Level for this device even though the device supposedly supports this functionality
Error 1: Get Storage information failed.
USB low-level info:
   bcdUSB: 512
   bDeviceClass: 0
   bDeviceSubClass: 0
   bDeviceProtocol: 0
   idVendor: 2717
   idProduct: ff40
   IN endpoint maxpacket: 512 bytes
   OUT endpoint maxpacket: 512 bytes
   Raw device info:
      Bus location: 1
      Device number: 20
      Device entry info:
         Vendor: Xiaomi
         Vendor id: 0x2717
         Product: Mi-2s (id2) (MTP)
         Vendor id: 0xff40
         Device flags: 0x18008106
Configuration 0, interface 0, altsetting 0:
   Interface description contains the string "MTP"
   Device recognized as MTP, no further probing.
Device info:
   Manufacturer: Xiaomi
   Model: Redmi Note 4
   Device version: 1.0
   Serial number: ******
   Vendor extension ID: 0x00000006
   Vendor extension description: microsoft.com: 1.0; android.com: 1.0;
   Detected object size: 64 bits
   Extensions:
        microsoft.com: 1.0
        android.com: 1.0
Supported operations:
   1001: Get device info
   1002: Open session
   1003: Close session
   1004: Get storage IDs
   1005: Get storage info
   1006: Get number of objects
   1007: Get object handles
   1008: Get object info
   1009: Get object
   100a: Get thumbnail
   100b: Delete object
   100c: Send object info
   100d: Send object
   1010: Reset device
   1014: Get device property description
   1015: Get device property value
   1016: Set device property value
   1017: Reset device property value
   101b: Get partial object
   9801: Get object properties supported
   9802: Get object property description
   9803: Get object property value
   9804: Set object property value
   9805: Get object property list
   9810: Get object references
   9811: Set object references
   95c1: Get Partial Object (64bit Offset)
   95c2: Send Partial Object
   95c3: Truncate Object
   95c4: Begin Edit Object
   95c5: End Edit Object
Events supported:
   0x4002: ObjectAdded
   0x4003: ObjectRemoved
   0x4004: StoreAdded
   0x4005: StoreRemoved
   0x4006: DevicePropChanged
Device Properties Supported:
   0xd401: Synchronization Partner
   0xd402: Friendly Device Name
   0x5003: Image Size
   0x5001: Battery Level
   0xd407: Perceived Device Type
Playable File (Object) Types and Object Properties Supported:
   3000: Undefined Type
   3001: Association/Directory
   3004: Text
   3005: HTML
   3008: MS Wave
   3009: MP3
   300b: MPEG
   3801: JPEG
   3802: TIFF EP
   3804: BMP
   3807: GIF
   3808: JFIF
   380b: PNG
   380d: TIFF
   b901: WMA
   b902: OGG
      dc01: Storage ID UINT32 data type ANY 32BIT VALUE form READ ONLY GROUP 0x0
      dc02: Object Format UINT16 data type ANY 16BIT VALUE form READ ONLY GROUP 0x0
      dc03: Protection Status   b903: AAC
   b982: MP4
      dc01: Storage ID UINT32 data type ANY 32BIT VALUE form READ ONLY GROUP 0x0
      dc02: Object Format UINT16 data type ANY 16BIT VALUE form READ ONLY GROUP 0x0
      dc03: Protection Status   b983: MP2
   b984: 3GP
   ba05: Abstract Audio Video Playlist
   ba10: WPL Playlist
   ba11: M3U Playlist
   ba14: PLS Playlist
   ba82: XMLDocument
   b906: FLAC
   3811: DNG
   3812: Unknown(3812)
Special directories:
   Default music folder: 0xffffffff
   Default playlist folder: 0xffffffff
   Default picture folder: 0xffffffff
   Default video folder: 0xffffffff
   Default organizer folder: 0xffffffff
   Default zencast folder: 0xffffffff
   Default album folder: 0xffffffff
   Default text folder: 0xffffffff
MTP-specific device properties:
   Friendly name: (NULL)
   Synchronization partner: (NULL)
libmtp supported (playable) filetypes:
   Folder
   Text file
   HTML file
   RIFF WAVE file
   ISO MPEG-1 Audio Layer 3
   MPEG video stream
   JPEG file
   BMP bitmap file
   GIF bitmap file
   JFIF file
   Portable Network Graphics
   TIFF bitmap file
   Microsoft Windows Media Audio
   Ogg container format
   Advanced Audio Coding (AAC)/MPEG-2 Part 7/MPEG-4 Part 3
   MPEG-4 Part 14 Container Format (Audio+Video Emphasis)
   ISO MPEG-1 Audio Layer 2
   Abstract Playlist file
   XML file
   Free Lossless Audio Codec (FLAC)
ERROR: Could not close session!
inep: usb_get_endpoint_status(): Resource temporarily unavailable
OK.
```

Does this work for you with the old version? Maybe my smartphone is broken.
