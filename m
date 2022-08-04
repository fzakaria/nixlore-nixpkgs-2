From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd doesn't restore backlight levels
Date: Thu, 04 Aug 2022 08:47:32 +0000
Message-ID: <178345.c1204955716@nixpkgs.nixlore.dev>
In-Reply-To: <178345@nixpkgs.nixlore.dev>
References: <178345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178345#issuecomment-1204955716
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also not sure if/how systemd passes this state into the initramfs though, so this may fundamentally not work?

I still don't know how it's supposed to work at all --- restoring backlight levels implies knowing what they previously were, and that can only be determined from the root filesystem. I suppose it could also be stored in an EFI variable, but I don't think that it is.

So the reason it doesn't work is that it doesn't know what level it should restore to.

EDIT: and NickCao's issue is because if i915 is present it _tries_ to restore the level (but doesn't know what to restore to), while if it's not loaded until the main system is booted it does.
