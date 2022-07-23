From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pulseaudioFull: fix wrapGApp wrapping, fix vm tests
Date: Sat, 23 Jul 2022 16:54:04 +0000
Message-ID: <180976.c1193154844@nixpkgs.nixlore.dev>
In-Reply-To: <180976@nixpkgs.nixlore.dev>
References: <180976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180976#issuecomment-1193154844
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your feedback, @schmittlauch .

> I additionally suggest to only enable that symlink-wrapper dance when it's actually needed, based on the same condition like for including wrapGApps.

This would certainly simplify the build process without `wrapGApps`.  However, if we can assure ourselfes of the correctness of this symlink-wrapper dance, then I would rather avoid the additional complexity of optional-branches.  Package size would only increase by a couple of symlinks, we avoid additional heterogenity in pulseaudio flavours, and bugs in the symlink dance would show up faster.  But maybe the maintainer @lovek323 has a preference here?

> I got it, forgot to check the hidden files:
> 
> ```console
> $ ls -lshA /nix/store/080v37wdjqrcscljklimk7p6zhpqzwsj-pulseaudio-15.0/bin
> total 508K
>  16K -r-xr-xr-x 1 root root  16K Jan  1  1970 pacat
>  64K -r-xr-xr-x 1 root root  61K Jan  1  1970 .pacat-wrapped
> [...]
> ```
> 
> But apparently we now have the same binaries in the package twice, `diff /nix/store/4f9zi1250bcm869kk6c3zgqpci9ysgmj-pulseaudio-15.0/{.bin-unwrapped/pulseaudio,bin/.pulseaudio-wrapped}` does not return any differences.

Hmm, you're looking into two different packages here.  In the package `/nix/store/4f9zi1250bcm869kk6c3zgqpci9ysgmj-pulseaudio-15.0`, the "unwrapped" binaries in `bin` should indeed be symlinks.  `diff` certianly sees no differences: It follows the symlink and compares the file with itself.  I can't explain why the expected symlinks in `/nix/store/080v37wdjqrcscljklimk7p6zhpqzwsj-pulseaudio-15.0` are instead real/normal files.  Can you provide the build recipe or otherwise explain how to build this one?
