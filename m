From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-collect-garbage -d fails when the disk is full (disk is out of free space)
Date: Thu, 31 Dec 2020 09:38:25 +0000
Message-ID: <107688.c752904142@nixpkgs.nixlore.dev>
In-Reply-To: <107688@nixpkgs.nixlore.dev>
References: <107688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107688#issuecomment-752904142
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

might or it might already be interesting to a sqlite vacume... however it may not work because the db can't be shrank at all, or there is not enough disk space to complete the vacume operation. It might not even have enough space after a successful vacume.. certainly not a case of doing a 'shake and vac to put the freshness back'.

https://senzing.zendesk.com/hc/en-us/articles/360007809333-Reclaim-Disk-Space-on-SQLite

i wonder if sqllite can reserve space it self, so it always has 'enough' spare space to do the operations it needs to begin a GC?

I think we can conclude like almost any unix system, running out of disk space is bad and should be avoided if possible
