From: "jankaifer" <jankaifer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsa-udev-rules: fix compatibility with new Oryx
Date: Sun, 02 Oct 2022 10:56:58 +0000
Message-ID: <193912.c1264612983@nixpkgs.nixlore.dev>
In-Reply-To: <193912@nixpkgs.nixlore.dev>
References: <193912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193912#issuecomment-1264612983
X-GitHub-Login: jankaifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> quite [recent PR](https://github.com/zsa/wally/pull/113)

That PR is from 2021. This breaking change that I'm trying to fix was introduced 2 months ago.

Their wiki was changed changed 2 months ago in this commit: https://github.com/zsa/wally/wiki/Linux-install/_compare/d017fc0c8c3694251413a5be11a244bb9c11aa55...95af406b898e730579def0e95922521ec4f484e3

And this is my conversation with ZSA: (sorry for formatting just dumped copied text from gmail)
```
+1 Makes sense, I will update the system option with my current udev rules.

Jan


On Wed, Sep 28, 2022 at 1:35 PM Florian Didron <[contact@ergodox-ez.com](mailto:contact@ergodox-ez.com)> wrote:
It's preferable to update your system options. I'm going to update the repo but will probably set the permission to 0664 which works on most traditional distros.

Best,
Florian Didron,
Lead Developer,
ZSA Technology Labs Inc. / [mem.dev](https://mem.dev/)
Sent from Front
On September 28, 2022 at 8:15 PM GMT+9 [jan@kaifer.cz](mailto:jan@kaifer.cz) wrote:

Thanks for the explanation.
So I will just copy my current udev rules into the system option or do you plan to make the updated files in wally repo nix compatible?

Cheers,
Jan


On Wed, Sep 28, 2022 at 1:06 PM Florian Didron <[contact@ergodox-ez.com](mailto:contact@ergodox-ez.com)> wrote:
Great, on your previous log screenshot chrome complained about not having write permission to the device, and from what I understand nixOS apps are ran into a separate context from the current logged in user.
Setting the mode to 666 gives write access to everyone.

Best,
Florian Didron,
Lead Developer,
ZSA Technology Labs Inc. / [mem.dev](https://mem.dev/)
Sent from Front
On September 28, 2022 at 8:00 PM GMT+9 [jan@kaifer.cz](mailto:jan@kaifer.cz) wrote:

Thank you, it works now.

Here is new chrome log if that helps:
image.png

Jan

On Wed, Sep 28, 2022 at 12:43 PM Florian Didron <[contact@ergodox-ez.com](mailto:contact@ergodox-ez.com)> wrote:
In your udev rules can you change the line

KERNEL=="hidraw*", ATTRS{idVendor}=="3297", MODE="0664", GROUP="plugdev"
to
KERNEL=="hidraw*", ATTRS{idVendor}=="3297", MODE="0666", GROUP="plugdev"

Basically change the MODE value from 0664 to 0666, and a reboot for good measure.

Best,
Florian Didron,
Lead Developer,
ZSA Technology Labs Inc. / [mem.dev](https://mem.dev/)
Sent from Front
On September 28, 2022 at 6:29 PM GMT+9 [jan@kaifer.cz](mailto:jan@kaifer.cz) wrote:

Here it is
image.png

On Wed, Sep 28, 2022 at 11:23 AM Florian Didron <[contact@ergodox-ez.com](mailto:contact@ergodox-ez.com)> wrote:
Can you try to connect again using chrome, then after the connection failure got to chrome://device-log/ and take a screenshot of the logs ?

Best,
Florian Didron,
Lead Developer,
ZSA Technology Labs Inc. / [mem.dev](https://mem.dev/)
Sent from Front
On September 28, 2022 at 6:04 PM GMT+9 [jan@kaifer.cz](mailto:jan@kaifer.cz) wrote:

Hi,

NixOS is basically just a distro with a declarative configuration.
It doesn't follow FHS (this is sometimes problematic) but that shouldn't be the case here.

Cool thing is that you can fully reproduce my system on your machine with my config:
https://gitlab.com/JanKaifer/nixos/-/blob/main/nixos/configuration.nix

It will take you a few hours if you don't know NixOS so I don't recommend trying it.
But just looking into the config might be a quick way to give you some info about my system.

The browser console is empty (that was the first thing I checked).
I was testing it with a new chrome installation without extensions.

Removing the Oryx key didn't work.

Thanks,
Jan



On Wed, Sep 28, 2022 at 10:36 AM Florian Didron <[contact@ergodox-ez.com](mailto:contact@ergodox-ez.com)> wrote:
Hi Jan,

I'm still reading about nixOS, but in the meantime. can you take a screenshot of the browser's console after trying to connect to live training ?

Also can you try to remove the Oryx Key on your layout https://configure.zsa.io/moonlander/layouts/QBDVg/latest/0/0/

Recompile and flash again then retry a training session.

Best,
Florian Didron,
Lead Developer,
ZSA Technology Labs Inc. / [mem.dev](https://mem.dev/)
Sent from Front
On September 27, 2022 at 8:11 PM GMT+9 [jan@kaifer.cz](mailto:jan@kaifer.cz) wrote:

Hi,

my layout is here: https://configure.zsa.io/moonlander/layouts/QBDVg/latest/1
I rebooted my computer after applying the changes.

Cheers,
Jan

On Tue, Sep 27, 2022 at 1:06 PM Florian Didron <[contact@ergodox-ez.com](mailto:contact@ergodox-ez.com)> wrote:
Hi Jan,

Thanks for pointing to the outdated udev rules. Before I change them I would like to make sure things are working properly on your env.

Can you point me to your layout's url ? Also just to make sure you did go through a logout or reboot after updating the rules ?

Best,
Florian Didron,
Lead Developer,
ZSA Technology Labs Inc. / [mem.dev](https://mem.dev/)
Sent from Front
On September 27, 2022 at 6:25 PM GMT+9 [jan@kaifer.cz](mailto:jan@kaifer.cz) wrote:

Hi,

I just tried fixing the issue with local override and I have the following udev rule file:

❯ cat /etc/udev/rules.d/99-local.rules
# Rules for Oryx web flashing and live training
KERNEL=="hidraw*", ATTRS{idVendor}=="16c0", MODE="0664", GROUP="plugdev"
KERNEL=="hidraw*", ATTRS{idVendor}=="3297", MODE="0664", GROUP="plugdev"

# Legacy rules for live training over webusb (Not needed for firmware v21+)
# Rule for all ZSA keyboards
SUBSYSTEM=="usb", ATTR{idVendor}=="3297", GROUP="plugdev"
# Rule for the Moonlander
SUBSYSTEM=="usb", ATTR{idVendor}=="3297", ATTR{idProduct}=="1969", GROUP="plugdev"
# Rule for the Ergodox EZ
SUBSYSTEM=="usb", ATTR{idVendor}=="feed", ATTR{idProduct}=="1307", GROUP="plugdev"
# Rule for the Planck EZ
SUBSYSTEM=="usb", ATTR{idVendor}=="feed", ATTR{idProduct}=="6060", GROUP="plugdev"

# Wally Flashing rules for the Ergodox EZ
ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789B]?", ENV{ID_MM_DEVICE_IGNORE}="1"
ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789A]?", ENV{MTP_NO_PROBE}="1"
SUBSYSTEMS=="usb", ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789ABCD]?", MODE:="0666"
KERNEL=="ttyACM*", ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789B]?", MODE:="0666"

# Wally Flashing rules for the Moonlander and Planck EZ
SUBSYSTEMS=="usb", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="df11", MODE:="0666", SYMLINK+="stm32_dfu"

# Don't manage interfaces created by nixos-container.
ENV{INTERFACE}=="v[eb]-*", ENV{NM_UNMANAGED}="1"

KERNEL=="tun", TAG+="systemd"

# Miscellaneous devices.
KERNEL=="kvm",                  MODE="0666"

# Needed for gpm.
SUBSYSTEM=="input", KERNEL=="mice", TAG+="systemd"

SUBSYSTEM=="misc", KERNEL=="sgx_enclave",   SYMLINK+="sgx/enclave"
SUBSYSTEM=="misc", KERNEL=="sgx_provision", SYMLINK+="sgx/provision"


But the behaviour is still the same. Flashing works and train doesn't.
I rebooted my machine after aplying these changes.

Cheers,
Jan

On Mon, Sep 26, 2022 at 9:44 PM Jan Kaifer <[jan@kaifer.cz](mailto:jan@kaifer.cz)> wrote:
The option is indeed outdated.
The reason is that it loads the udev rule from the repo.
https://github.com/zsa/wally/tree/master/dist/linux64
These files were not updated with the new setup. Would that be possible?
That would make future updates easier.

Thanks.

On Fri, Sep 23, 2022 at 9:51 PM Robin Leinonen <[contact@zsa.io](mailto:contact@zsa.io)> wrote:
Sounds good! Yeah, I hope this can be fixed quickly. :) Let me know if this doesn't work, or anything else comes up! 

—
Robin Leinonen,
Customer Service,
ZSA Technology Labs Inc.

Sent from Front
On September 23, 2022 at 2:29 PM CDT [jan@kaifer.cz](mailto:jan@kaifer.cz) wrote:

Cool, thanks for the tip. That seems very likely.
These options in NixOs are usually getting patched pretty quickly. Maybe the original author doesn't need training mode anymore.
I will double-check and open a PR if there is one needed (against NixOs).

Thanks for your help,
Jan

On Fri, Sep 23, 2022, 19:35 Robin Leinonen <[contact@zsa.io](mailto:contact@zsa.io)> wrote:
Got it! I do think it's somewhat likely that the system option is not up to date. We changed the guide a little bit a few months ago with the new firmware revision, so it's similar, but not quite the same. That would also be consistent with flashing working but Live Training not working. 

Let me know what you find! 

—
Robin Leinonen,
Customer Service,
ZSA Technology Labs Inc.

Sent from Front
On September 23, 2022 at 12:12 PM CDT [jan@kaifer.cz](mailto:jan@kaifer.cz) wrote:

Hi, I'm.

I'm using NixOs (Linux) and enabled the flag hardware.keyboard.zsa.enable = true;
That should do all the things mentioned in the guide that you linked.

Flashing worked and even training worked fine on this system. It broke after I flashed new layout from Linux.

I also had similar issues on my Mac, but it was never persistent (restarting browser helped on Mac).

I can double check that the NixOs system option is up to date with the tutorial. I will have time to do that next weekend.

Cheers,
Jan


On Fri, Sep 23, 2022, 17:26 Robin Leinonen <[contact@zsa.io](mailto:contact@zsa.io)> wrote:
Hi Jan! It looks like you're on Linux there, right? Have you gone through our [new Linux setup for Live Training](https://github.com/zsa/wally/wiki/Live-training-on-Linux)? 

Let me know! 

—
Robin Leinonen,
Customer Service,
ZSA Technology Labs Inc.

Sent from Front
On September 23, 2022 at 6:59 AM CDT [jan@kaifer.cz](mailto:jan@kaifer.cz) wrote:

Hi ZSA,

thanks for a great keyboard.
I have issues with the training mode. Selecting the keyboard in the Chrome UI doesn't work.

Jan
```
