From: "keeakita" <keeakita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Thu, 20 Jun 2024 01:19:17 +0000
Message-ID: <225743.c2179647935@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2179647935
X-GitHub-Login: keeakita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@guibou 

> (are you using X or wayland?)

I'm on Wayland, specifically sway.

Re your extra outputs, I don't actaully see much different. I get exactly the same `lsmod` output, and the only `dmesg` diff is that doesn't report failure:

```
[   26.652612] intel-ipu6-psys intel-ipu6-psys0: pkg_dir entry count:8
[   26.652765] intel-ipu6-psys intel-ipu6-psys0: psys probe minor: 0
[   36.177794] intel-ipu6-isys intel-ipu6-isys0: bind ov01a10 18-0036 nlanes is 1 port is 2
[   36.177952] intel-ipu6-isys intel-ipu6-isys0: All sensor registration completed.
```

I also get slightly different results from dsdt:
```
        Device (CAM0)
        {
            Name (_HID, "INT3471")  // _HID: Hardware ID
            Name (_DDN, "IMX135-CRDG2")  // _DDN: DOS Device Name
            Name (_UID, "0")  // _UID: Unique ID
--
        Device (CAM1)
        {
            Name (_HID, "INT3474")  // _HID: Hardware ID
            Name (_DDN, "OV2740-CRDG2")  // _DDN: DOS Device Name
            Name (_UID, "0")  // _UID: Unique ID
```

The only other difference I see if our specific minor versions of NixOS. I'm going to try rebuilding my system off a more recent 23.11 and see if things still work.
