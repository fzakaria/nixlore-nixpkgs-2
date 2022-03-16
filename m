From: "peterwilli" <peterwilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos/luksroot: Add `askForPin` option
Date: Wed, 16 Mar 2022 10:09:56 +0000
Message-ID: <149241.c1068950496@nixpkgs.nixlore.dev>
In-Reply-To: <149241@nixpkgs.nixlore.dev>
References: <149241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149241#issuecomment-1068950496
X-GitHub-Login: peterwilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if renaming `reusePassphrases` would be appropriate since it is applicable to more than just unlocking a disk with the help of a FIDO2 device, where `reusePin` may make more sense. You do make a good point about the salt as well, that the entire passphrase consists of an optional salt, pin if required by the device, and what the FIDO2 device provides, so reusing a passphrase in this context could mean saving the pin and salt for other disks to use. Potentially, something like `fido2luks print-secret` could be used to just save the final secret for unlocking the disk, but I believe that would mean the same `fido2luks` credential would need to be used for each disk (is that an anti-pattern?).

I think that indeed is an anti-pattern, because we shouldn't assume one setup over the other. The way I understand it, is it'd mean that both the salt and the pin should be equal for both disks or none at all.

It's kind of hard to tell really, like, if one really wants both disks to be unlockable using a different salt or pin, then it's doubtful you wish to unlock it at boot-time. It *could* be safe to say that if you wish to decrypt disks at boot, they share the same key, whether it be a pin or salt.

But I could be wrong there. I just don't really see the appeal nor the gain in security in typing 2 different salts at boot time, each boot. 

Maybe someone who has a setup like this can step in and give a reason why they have it!

Until then, I think that at least allowing the user to reuse the salt in addition to the pin makes sense, since it's more likely they have the same salt if they also use the same pin.

As for to rename `reusePassphrases`, I had another reason for this. When we boot into the bootloader we ask the user to enter a passphrase (not part of our PR) (see: https://github.com/NixOS/nixpkgs/blob/9d5ebae270cc8d59ac9bc797a2cc651ea58307e0/nixos/modules/system/boot/luksroot.nix#L163).

This is actually the salt, and not really the passphrase to actually unlock a LUKS drive. If we keep `reusePassphrases`, it maybe makes sense to change the prompt for when FIDO2LUKS in enabled, because at one point or other there is some kind of conflict in terminology that I think has to be resolved if we offer the user more options to reuse their keys (whatever they might be).
