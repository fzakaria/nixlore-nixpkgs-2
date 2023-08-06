From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: Add mirroredBoots
Date: Sun, 06 Aug 2023 13:12:23 +0000
Message-ID: <246897.c1666855819@nixpkgs.nixlore.dev>
In-Reply-To: <246897@nixpkgs.nixlore.dev>
References: <246897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246897#issuecomment-1666855819
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linked thread is still insightful:

> But just doing mirroring from linux side is not sufficient. The firmware/boot loader can write to the ESP too, and since they don't do RAID things will fall apart badly. And yes, sd-boot writes to the ESP if boot counting/boot assessment is enabled.
> 
> On top of that, the ESP is shared between OSes, so as soon as you do multi boot things fall apart even worse.

https://github.com/systemd/systemd/issues/12468#issuecomment-698782077

mirroredBoots would suffer from the same issue even if its not RAID.

This also means that just by virtue of implementing this bespoke feature we will make our lives harder keeping up with systemd updates since they have already signalled that mirroring the ESP is not something they even consider.

Couldn't you implement this more cleanly by writing a systemd service that checks for file changes on the ESP and then copies all files to the configured locations? This would also take care of multi boot, boot counting etc.

> I mean there's also boot.loader.grub.mirroredBoots

I believe `grub.mirroredBoot` came from the MBR era where this somewhat made sense but they just adapted it to UEFI. Anyways, we shouldn't let what we have done with Grub lead our design. This will not lead to a good place.
