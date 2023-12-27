From: "preisi" <preisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd decryption prompt times out after 90 seconds
Date: Wed, 27 Dec 2023 20:59:38 +0000
Message-ID: <250003.c1870623211@nixpkgs.nixlore.dev>
In-Reply-To: <250003@nixpkgs.nixlore.dev>
References: <250003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250003#issuecomment-1870623211
X-GitHub-Login: preisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now, for those having this problem in the non-ZFS case: **This means you should set your file system device to `/dev/mapper/foo`, not `/dev/disk/by-whatever/whatever`.** This will ensure that it only times out when the actual physical device fails to appear, not when you fail to enter the passphrase in time. By depending on anything other than `/dev/mapper/foo`, you're failing to get the timeout override that makes this all work.

Thank you very much for looking into this issue. However, even with your recommended fix the password prompt times out after 90 seconds (the result being the emergency mode). It seems that mounting the `/boot` partition is the problem as it is the only remaining file system device still being supplied as `/dev/disk/by-uuid/...`. (Also, it fails to mount when NixOS tries to keep on booting after decryption after the timeout).
Then again, `/boot` is not encrypted in my specific case, my setup is rather simple with an unencrypted boot-partition (vfat) + LVM-over-Luks for the remainder (which are supplied via `/dev/mapper/...`).

Do you have any pointers/ideas on how to further debug this or even a solution at hand?
