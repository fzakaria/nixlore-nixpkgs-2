From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boinc: Make xss optional
Date: Mon, 05 Dec 2022 00:21:35 +0000
Message-ID: <203272.c1336567420@nixpkgs.nixlore.dev>
In-Reply-To: <203272@nixpkgs.nixlore.dev>
References: <203272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203272#issuecomment-1336567420
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there currently any situation in which the idle detection actually works? Reading [BOINC/boinc#2256](https://github.com/BOINC/boinc/issues/2256), it sounds like it can't work when boinc runs under its own user.

This isn't something I've looked into much myself, since I didn't want to use the idle detection anyway. But the thread does seem to discuss some at-least-partially effective workarounds, albeit with pretty significant caveats:

> My solution (really a workaround) is to run an ExecStart script (this is using systemd) to copy the -auth file used by sddm to the boinc account HOME and name it .Xauthority, and also set DISPLAY to :0. boinc now has access to the display. [...] Will still fail if I log out and in again (as Xorg will restart, IIRC), but I don't usually do that - I shut-down the system.

> After adding this to my $HOME/.profile - xhost + SI:localuser:boinc > /dev/null - the mesages go away. But if I lock the screen they come back.
