From: "uosis" <uosis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GnuPG: add scdaemon shared access patch
Date: Mon, 14 Sep 2020 22:28:15 +0000
Message-ID: <97951.c692346902@nixpkgs.nixlore.dev>
In-Reply-To: <97951@nixpkgs.nixlore.dev>
References: <97951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97951#issuecomment-692346902
X-GitHub-Login: uosis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should this patch use `fetchpatch` (making it easier to update the patch given that https://github.com/GPGTools/MacGPG2/blob/dev/patches/gnupg/scdaemon_shared-access.patch seems to change every now and then with newer GPG releases) or does that not work for this package?

I see no reason to not use `fetchpatch` - I was just following the same pattern as other patches in this package. Changed to use `fetchpatch`.


> GPG upstream seems to find shared card access controversial because it may (apparently?) allow other apps to interact with a hardware-button security key than the one that requested the operation (GPG), see https://wiki.archlinux.org/index.php/GnuPG#Shared_access_with_pcscd (now linked in the comment).

And just to add to this, while the security concern may have had some weight in the old days of plain "dumb" smartcards, now that smartcards are actually USB tokens with physical button authorization for each operation, the whole argument is moot.



> @uosis How is this added feature supposed to be used? The [Arch wiki](https://wiki.archlinux.org/index.php/GnuPG#Shared_access_with_pcscd) says
> 
> > After patching your `scdaemon` you can enable shared access by modifying your `scdaemon.conf` file and adding `shared-access` line end of it.
> 
> Should there also be a NixOS setting to enable that easily?

It is a user level configuration setting in `~/.gnupg`, so I don't think there is anything to do here at NixOS level. I have home-manager branch that adds this option that I will try to get merged in after this PR is in.
