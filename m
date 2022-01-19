From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building a NixOS system with the linux_rpi* kernels fails with `Module ... not found in directory`
Date: Wed, 19 Jan 2022 17:53:44 +0000
Message-ID: <154163.c1016718630@nixpkgs.nixlore.dev>
In-Reply-To: <154163@nixpkgs.nixlore.dev>
References: <154163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154163#issuecomment-1016718630
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not in a reliable manner, and it's not a raspberry pi issue, but a kernel config difference issue.

Even mainline kernels may face such issues. The simpledrm changes we should do to the config will exhibit the same issue, but across different kernel revisions. (Though yeah, the package version can be used to modulate.)

Furthermore, I believe this is going to be a game of whack-a-mole to play on every module addition.

The semantics about kernel modules in stage-1 were changed in a way that makes them *more correct* (can't be missing), but this was done without an escape hatch.

The more correct solution, I think, would be to move away from lists, which we can't edit, and use an attrset with values indicating "mandatory", "optional", and a value to "remove" an entry (e.g. null). But this would need to be done in a way that is not disruptive to current setups, and that's where I lose steam.
