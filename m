From: "allgreed" <allgreed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub: error: symbol grub_calloc not found (after upgrade to 21.05)
Date: Tue, 05 Oct 2021 16:03:57 +0000
Message-ID: <127925.c934545788@nixpkgs.nixlore.dev>
In-Reply-To: <127925@nixpkgs.nixlore.dev>
References: <127925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127925#issuecomment-934545788
X-GitHub-Login: allgreed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workaround (requires a live installation media and internet connection, obviously worked for me):
```bash
# from live installation, mount your host / to live /mnt
nix-shell -p "(import (builtins.fetchurl https://matthewbauer.us/generate-versions.nix) {}).grub2.\"2.04\""
# repeat per boot drive
grub-install --root-directory=/mnt /dev/sd[your letter of choice]
```

Related:
- literally any ask-ubuntu / stack page telling to reinstall grub
- http://matthewbauer.us/blog/all-the-versions.html

I think it might be possible to substitute the `realGrub` used by [nixos grub module](https://github.com/NixOS/nixpkgs/blob/nixos-21.05/nixos/modules/system/boot/loader/grub/grub.nix) so that subsequent application of `nixos-rebuild` don't install the latest grub therefore breaking the boot again, however I haven't unlocked ancient secrets™ yet, so no idea how to do it.

Note to maintainers: can a sensible check be implemented to prevent this kind of issues (new grub breaking BIOS boot) in the future? I'll take a reproducible non-working printer any time over a working statefull mess, however booting is kind of critical. Again, I've got no idea how to achieve this, but I'm willing to try to do it / help / make a damn sandwich for someone working on it should an idea emerge.
