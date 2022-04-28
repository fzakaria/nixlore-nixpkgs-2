From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Thu, 28 Apr 2022 17:33:07 +0000
Message-ID: <161788.c1112481194@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1112481194
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now the GNOME ISO starts like this:

> Also the keyboard does not work anymore. I can't input anything after boot (works in the boot menu).

I've noticed these two issues happen on and off, but only when running in virtual machines. In testing on bare metal, I've never run into this. I'll look into it nonetheless.



> Can't we change (and move up) the part that says "type `sudo systemctl start displaymanager`" (which is a lie, you don't need to do that) to "Desktop is starting..." (preferably in bold/colored font)

Seems like text comes from https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/profiles/installation-device.nix, and is referenced here https://github.com/NixOS/nixpkgs/blob/84a384509d21f470938a121669a580b20c62adf0/nixos/modules/installer/cd-dvd/installation-cd-base.nix#L15
So we could probably just make a new `installation-graphical-device.nix` or similar. Another option is to just add some logic that prevents the getty autologin and printing of the line here: https://github.com/NixOS/nixpkgs/blob/84a384509d21f470938a121669a580b20c62adf0/nixos/modules/profiles/installation-device.nix#L51
