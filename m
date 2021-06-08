From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos rpi bootloader: install files for raspberry pi 4 (rpi4)
Date: Tue, 08 Jun 2021 18:06:25 +0000
Message-ID: <112677.c856981616@nixpkgs.nixlore.dev>
In-Reply-To: <112677@nixpkgs.nixlore.dev>
References: <112677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112677#issuecomment-856981616
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR only affects installing *U-Boot* files to a *boot partition*. This is not how the generic image was conceived to be used.

NixOS should not manage the firmware used to boot itself on ARM. This is because it's unknown exactly *how* it was installed at the first place, and will work differently depending on the system. Supporting it for a specific class of hardware (Raspberry Pi) is only going to cause some more confusion.

I believe NixOS should not manage the firmware for many reasons. The first is that the firmware should stay neutral to the operating system it intends to boot.

The second, and more important, is that it is impossible to handle the firmware through generations. So a firmware update can break currently working generations, maybe even prevent the system from booting anything at all. Handling firmware updates through a different mechanism (which doesn't exist at this point) ensures a routine NixOS upgrade won't prevent the system from booting at all.

In many ways, the current "`FIRMWARE` partition" approach *is* a proto Tow-Boot. It is a distinct firmware blob installed on the same storage media as the OS is. It is not managed by NixOS.

On thing to realize is that right now we produce a NixOS SD image which *coincidentally* ships with the Raspberry Pi firmware pre-installed because it is prohibitively difficult to install it after the fact. If it wasn't, it would be like other ARM systems, "bring your own firmware".

* * *

The `boot.loader.raspberryPi` is not expected to be used with *any* the generic SD images produced since adding support for the "`FIRMWARE`" partition approach. That is, the U-Boot installed on it is not handled by the installed operating system.

Using any `boot.loader.raspberryPi` option with those images *will* break assumptions, either in the options themselves or in the behaviour of the images.

If it was just me, the `boot.loader.raspberryPi` options would have been marked as deprecated already as they *do* cause confusion (rightfully so!).

* * *

The current recommendation is:

**If** the image you are using was originally built with the `boot.loader.raspberryPi` approach in mind, continuing to use it should be fine. It should already be working, no? If it does not, it's another problem not fixed by this PR.

**If** the image you are using was originally built with an unmanaged `FIRMWARE` partition for a *U-Boot* install, do not use any `boot.loader.raspberryPi` options.

Is there anything I'm missing here?
