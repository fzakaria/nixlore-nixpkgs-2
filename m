From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] virtualbox: 6.1.30 -> 6.1.34
Date: Mon, 04 Jul 2022 20:38:46 +0000
Message-ID: <177413.c1174306820@nixpkgs.nixlore.dev>
In-Reply-To: <177413@nixpkgs.nixlore.dev>
References: <177413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177413#issuecomment-1174306820
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this pull request with kernels 5.4.200, 5.10.124, 5.15.49, and 5.18.6 from current nixos-22.05 channel. They all compile fine and permit to start and use virtual machines.  So I recommend this pull request being merged.

*However*, I recently stumbled over a nasty bug in VirtualBox if used with newer kernels including newer LTS kernels: https://github.com/NixOS/nixpkgs/issues/179210 .  The linux-5.18-patch included in the pull request at hand tries to address the bug, but it fails to fix it on LTS kernel branches prior to 5.18.  There is an updated version of this patch available and I have just submitted a pull request for master to fix this bug for LTS kernels: https://github.com/NixOS/nixpkgs/pull/180165 .

Is it possible to just cherry-pick my commit from that pull request on top of the backport pull request at hand?  That would be very nice.  Otherwise I could also ask to add the backport label in my pull request, but it would probably be to early since the pull request at hand hasn't been merged yet and github would rightly complain about merge conflicts.
