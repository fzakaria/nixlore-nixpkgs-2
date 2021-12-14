From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub: error: symbol grub_calloc not found (after upgrade to 21.05)
Date: Tue, 14 Dec 2021 19:32:34 +0000
Message-ID: <127925.c993911418@nixpkgs.nixlore.dev>
In-Reply-To: <127925@nixpkgs.nixlore.dev>
References: <127925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127925#issuecomment-993911418
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was feeling bold and tried again on my HP Microserver Gen8 to go directly to 21.11 this time, and got the same issue.
Needless to say it's a pain since I can only do recovery stuff via `iLO` and a remote mounted ISO, which is not very robust (it often unmounts during boot).

Thanks to @allgreed I got grub going again with the above recipe, but somehow the kernel wasn't found by it.

Adding one more grub device (my MBRs are a bit funky including an SD card due to some peculiar controller stuff if you don't want boot from RAID) after booting from install ISO (like @wamserma suggested) and just running `nixos-install` over the old installation appears to have solved the issue, i.e. it now boots correctly with `grub-2.06`
