From: "mdevlamynck" <mdevlamynck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_14: set knownVulnerabilities
Date: Sun, 21 Feb 2021 08:37:36 +0000
Message-ID: <113054.c782820673@nixpkgs.nixlore.dev>
In-Reply-To: <113054@nixpkgs.nixlore.dev>
References: <113054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113054#issuecomment-782820673
X-GitHub-Login: mdevlamynck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a problem of stability vs security and doing the best thing vs actually having the man power to pull it off. Maybe there is a tradeoff to be found.

> Yes. They aren't set in stone but it's a new release every six months and they are EOL when there is two newer releases.

Does that mean we can expect a similar breakage around the middle / end of every nixos release? Maybe a simpler solution would be to plan for this since we know in advance it will happen (if we more or less know the release schedule for go and nixos). By plan for this I mean something like making sure most of the packages depending on go wont break. It seems like a nice tradeoff between workload and limiting breakage (for instance syncthing had an update for go 1.15 available). If you are already doing something along those lines how can we improve it? Having maintainers test their packages to split the workload?

As a side note, if we care about the security of users, then fixing the breakage is still important. Most people will probably just stop updating their system until the breakage is fixed (which in this case means using go 1.14 before it was marked as potentially vulnerable). I know that's what I'd do at least.

Also should we move this discussion to the discourse?
