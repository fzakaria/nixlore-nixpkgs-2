From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/restic: add wrapper scripts that set parameters for backup
Date: Thu, 24 Aug 2023 08:00:17 +0000
Message-ID: <251062.r1592975402@nixpkgs.nixlore.dev>
In-Reply-To: <251062@nixpkgs.nixlore.dev>
References: <251062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251062#pullrequestreview-1592975402
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

First, thanks for your work and changes!

As @MinerSebas I also had to wrap my head around those changes until I understood their impact. Thus, I would also ask for some additional documentation for this feature, as it populates the environment with new custom `restic-${repository}` commands. A mention could also be placed in the changelog for the next NixOS release.

However, I welcome those commands as before I had to inspect the created systemd unit and rebuild the needed restic command for manual resitc tasks.

But for the sake of a clean `$PATH`, maybe you should consider adding an option to enable or disable this feature for each backup, `services.restic.backups.<name>.createWrapper` or some better fitting name.
