From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Sat, 27 Jan 2024 01:50:26 +0000
Message-ID: <260754.c1912908878@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-1912908878
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I couldn't get NixOS to boot automatically

I don't think EFI runtime variables are supported (yet?), so you should set `boot.loader.efi.canTouchEfiVariables = false;` (and `boot.loader.grub.efiInstallAsRemovable = true;` for GRUB, I think? I'm using systemd-boot).

> Finally, probably through lack of experience at this level and limited free time, I haven't managed to get a desktop environment to boot once it's installed and the vendor kernel applied. I suspect that probably just needs some `config.txt` modifications, so if I crack that particular case I'll share my findings and/or submit a PR.

You need to add `dtoverlay=vc4-kms-v3d-pi5` for the GPU driver to work (I've added this to the wiki page). From there, Wayland DEs should work. I wasn't able to get X11 to work, and from what I can tell upstream doesn't support it on this hardware. I had some issues with graphical corruption on KDE that didn't happen on GNOME, but I was going to wait for Plasma 6 before looking in to that further.
