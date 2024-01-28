From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Sun, 28 Jan 2024 14:44:40 +0000
Message-ID: <225743.c1913620803@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1913620803
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave it a try, applied the patches to kernel, libcamera and pipewire.

https://gist.github.com/flokli/4f510cef361c41694b2aa35cc63ac0cd contains the patches to my config repo, which currently uses  nixpkgs 612f97239e2cc474c13c9dafa0df378058c5ad8d. Note the pipewire/libcamera override causes a lot of rebuilds.

Unfortunately it doesn't look like it's sufficient yet, as the camera doesn't show up yet. Pointers welcome, otherwise I guess we'll have to wait for the [FOSDEM talk](https://fosdem.org/2024/schedule/event/fosdem-2024-3013-a-fully-open-source-stack-for-mipi-cameras/) ;-)

Edit: I peeked in dmesg and realized I still need to provide firmware. After adding this:

```
hardware.firmware = [ pkgs.ipu6-camera-bins ];
```

It looks like the camera gets initialized:
```
[   18.333767] intel-ipu6 0000:00:05.0: enabling device (0000 -> 0002)
[   18.333952] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x0 mask 0xff
[   18.334459] intel-ipu6 0000:00:05.0: Unexpected CSR 0x0
[   18.334965] intel-ipu6 0000:00:05.0: Unexpected CSR 0x0
[   18.335472] intel-ipu6 0000:00:05.0: Unexpected CSR 0x0
[   18.335984] intel-ipu6 0000:00:05.0: Unexpected CSR 0x0
[   18.336491] intel-ipu6 0000:00:05.0: Unexpected CSR 0x0
[   18.337000] intel-ipu6 0000:00:05.0: Unexpected CSR 0x0
[   18.337746] intel-ipu6 0000:00:05.0: Unexpected CSR 0x0
[   18.338513] intel-ipu6 0000:00:05.0: Unexpected CSR 0x0
[   18.339277] intel-ipu6 0000:00:05.0: Unexpected CSR 0x0
[   18.339858] intel-ipu6 0000:00:05.0: Unexpected CSR 0x0
[   18.370736] intel-ipu6 0000:00:05.0: FW version: 20230102
[   18.376797] intel-ipu6 0000:00:05.0: Found supported sensor INT3474:01
[   18.376845] intel-ipu6 0000:00:05.0: Connected 1 cameras
[   18.379155] intel-ipu6 0000:00:05.0: Sending BOOT_LOAD to CSE
[   18.395226] intel-ipu6 0000:00:05.0: Sending AUTHENTICATE_RUN to CSE
[   18.467525] intel-ipu6 0000:00:05.0: CSE authenticate_run done
[   18.467531] intel-ipu6 0000:00:05.0: IPU6-v3[a75d] hardware version 5
```

`pw-cli` `list-objects` also lists a bunch of nodes:

[snip]

I'm not able to see any video stream though. `snapshot` complains about a missing portal, and it's not visible in the browser yet.

`pw-v4l2 obs-studio` shows a bunch of ipu6 capture devices too.
