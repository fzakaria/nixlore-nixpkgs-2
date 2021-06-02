From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests/test-driver: add shell_interact
Date: Wed, 02 Jun 2021 12:40:25 +0000
Message-ID: <125372.r674144290@nixpkgs.nixlore.dev>
In-Reply-To: <125372@nixpkgs.nixlore.dev>
References: <125372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125372#pullrequestreview-674144290
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please also document the function in `manual/development/writing-nixos-tests.xml` just to make sure it is more discoverable :-)

I've been thinking of doing some changes to the test runner for a while now. My main goal was, just as yours, to obtain a shell in the VMs without running them in graphical mode. The way I was thinking about implementing this was as Tmux session that would have a one "pane"(is that the right term?) for each VMs serial console. This would require adding a 2nd serial TTY to the VMs to not interfere with the test runner but that should not be harmful.

We could even have the default view be a split between machines spamming their dmesg/syslog and a clean Python shell (instead of the interleaved output we have now).
