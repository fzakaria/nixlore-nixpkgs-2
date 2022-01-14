From: "rytec-nl" <rytec-nl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Fri, 14 Jan 2022 17:02:09 +0000
Message-ID: <153072.c1013298447@nixpkgs.nixlore.dev>
In-Reply-To: <153072@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#issuecomment-1013298447
X-GitHub-Login: rytec-nl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for you time! I will work through your comments when I have some time available, hopefully before the end of next week.

Regarding the strange file placement and layout, that's due to how NoMachine seems to be setup. Their normal install procedure sort of creates its own rootfs in `/usr/NX/`. Except they also place copies of certain binaries in `/etc/NX`. Then they use config files in `/etc` where you can set the NX root (normally `/usr/NX`) except that there are _a lot_ of hardcoded paths to `/etc` for the binaries anyway.  I tried to patch a lot, including those obfuscated perl file which the weird bash function is for, but they also exist in the binaries. So my solution was to simply create the file paths instead of trying to patch those as well.

Besides the hard coded paths they are also very fond of keeping state in weird places like `/usr/NX/etc`. Which is what explains the symlinks to `/var/lib` 

The way I set it up now is what I did after spending a week of looking at strace output and cursing at finding yet another hard coded path :) So it is very possible it can be improved or simplified. I also do not know what preferred file locations are in Nix, so please point me at the correct locations!

Thanks again for your efforts!
