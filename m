From: "CyberT3C" <CyberT3C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Sat, 12 Jul 2025 18:00:25 +0000
Message-ID: <225743.c3065916229@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3065916229
X-GitHub-Login: CyberT3C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## OV01A1B IR Cam

Hey everyone,

I'm currently working on a Linux driver for the IR camera sensor (OV01A1B), used in some Dell XPS devices: https://github.com/CyberT3C/ov01a1b-driver

If you're interested in following the progress or contributing, I'd love your input! Ideally, we could test it across different devices to make it more robust.

When I started, I couldn't find a single discussion online with technical details about this sensor. After digging deep into the hardware and kernel subsystems, I decided to just build the driver myself—because, let's face it, without community effort, there likely won't ever be official support. I love my XPS and want to keep using it for a long time.

The good news: the driver is already able to communicate with the sensor and registers a V4L2 media device. So far, it's looking promising ;)

Now for the rant (friendly, but deserved):

Dell doesn't include any proper ACPI information for this sensor. No sensor name, no function blocks—nothing. Either they duct-taped their proprietary Windows driver together with hardcoded values, or there's some dynamic black-box configuration going on. Either way, it's not how it should be.

If anyone has access to a Windows installation on an affected device, could you extract the ACPI graph or DSDT for me? That would be incredibly helpful.

Intel, on the other hand, makes things worse by not even including the sensor name in their ipu-bridge driver. I had to patch that driver myself just to make the kernel acknowledge the sensor. These devices ship with Ubuntu preinstalled—how is it possible that upstream support is this broken?

Anyway, check out the repo if you're curious or want to help:
https://github.com/CyberT3C/ov01a1b-driver

Let's make it work. Together.

Cheers!
CyberT3C

PS @guibou I will put a debug guide for you together when I have some time.
