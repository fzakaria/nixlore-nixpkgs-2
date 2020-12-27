From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-collect-garbage -d fails when the disk is full (disk is out of free space)
Date: Sun, 27 Dec 2020 13:57:43 +0000
Message-ID: <107688.c751470882@nixpkgs.nixlore.dev>
In-Reply-To: <107688@nixpkgs.nixlore.dev>
References: <107688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107688#issuecomment-751470882
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse That's because ZFS is copy-on-write, which means to delete a file some blocks have to written which of course fails when you're out of space.  You can use reservations to reserve disk space for these cases.  This is also documented in the Wiki: https://nixos.wiki/wiki/NixOS_on_ZFS#Reservations

If you are already in trouble, then instead of deleting you can just overwrite files with empty ones using
```bash
echo > huge-ass-file
```
to free up space.
