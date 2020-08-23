From: "kidd" <kidd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broken python27Packages.urwid 2.1.1
Date: Sun, 23 Aug 2020 17:13:13 +0000
Message-ID: <94684.c678799806@nixpkgs.nixlore.dev>
In-Reply-To: <94684@nixpkgs.nixlore.dev>
References: <94684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94684#issuecomment-678799806
X-GitHub-Login: kidd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer isn't that what #95339 does? (disable tests on python2?). I tried to install the package with those modifications locally and worked. (Skipped tests).
 
(for other newbies' future ref): I figured out the reason why python2Packages.urwid was installed was as a dependency for `wicd`.  I'm not using `wicd`, so just ended up removing wicd.

`nix-store -q --tree /run/current-system` was the command that helped me to figure it out.
