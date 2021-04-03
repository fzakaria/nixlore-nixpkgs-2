From: "bramd" <bramd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] brltty: 6.1 -> 6.3; nixos/brltty: use upstream units
Date: Sat, 03 Apr 2021 21:05:25 +0000
Message-ID: <114745.c812925279@nixpkgs.nixlore.dev>
In-Reply-To: <114745@nixpkgs.nixlore.dev>
References: <114745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114745#issuecomment-812925279
X-GitHub-Login: bramd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Another issue is that the SupplementaryGroups for the brltty units contains
> > pulse-access
> 
> This is a group to control access to a system wide pulseaudio server, which is
> not the usual way to run pulseaudio (it's actually not recommended). In NixOS
> this doesn't seem to work currently: #114399. Anyway, I don't think pulseaudio
> is a requirement (and system wide even more so) and this shouldn't be an error:
> this should be reported upstream.

Based on BRLTTY's docs and mailing list archive, the idea here is that a user might want to run a system-wide Pulseaudio daemon to have seamless BRLTTY speech/audio output in a real text console as well as in a graphical environment. BRLTTY itself does not interface directly to Pulseaudio and will just output to ALSA, which Pulse emulates. Since this is not really recommended/supported, this would be a custom setup by the user anyway. You might argue that NixOS should create this group if the systemwide option for Pulse is enabled, which is not the behavior now. If that was the case, we could conditionally enable this additional group membership. For now I commented it out.

> > It seems some generic USB device identifiers are commented in the udev rules
> 
> We should probably ask about this too.

Based on commit history and old mailing list posts the idea here is that the default option is very safe to just drop in a system. So, it will not mess with any other devices that match these generic identifiers, such as the FTDI usb-serial converters. Some distributions include this in their base installation, so most braille displays can work out of the box when plugged in. I think it is reasonable to be a bit more unsafe and include these braille devices, since the user asked to enable braille support explicitly. I changed the make options to do this. If we ever want to include this in NixOS live CDs/base installations, which would ease the installation dramatically for braille display users, we might want to use the safe version without the generic identifiers and add an option to switch between these versions.

Speaking of options, would it be a good idea to rename the enabled option? We are not really just enabling/disabling a service anymore. Shouldn't it be something like `hardware.braille.enable`?

I did not change the option naming, but sent a PR to you containing the other changes.
