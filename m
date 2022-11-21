From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mastodon: Automatic db backup service
Date: Mon, 21 Nov 2022 15:55:04 +0000
Message-ID: <202180.c1322275596@nixpkgs.nixlore.dev>
In-Reply-To: <202180@nixpkgs.nixlore.dev>
References: <202180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202180#issuecomment-1322275596
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I may be mistaken, but my impression is that the content of the Redis database can be repopulated on startup, so it's not necessary to back it up.
> 
> This is also where scheduler sidekiq jobs are stored

It's ok to loose those, right? This is stuff like trending hashtags and so on, I think.

> > Why would we want to put the backups in a temporary directory?
> 
> The systemd-tmpfiles service, when started, creates directories for different tasks, not just temporary directories. Example -
> 
> https://github.com/NixOS/nixpkgs/blob/e665c8f51e5340a3485696625b5793f2b2ab0329/nixos/modules/services/web-apps/peertube.nix#L367-L372

Ah I see! Makes sense. [`services.postgresqlBackup`](https://search.nixos.org/options?channel=22.05&show=services.postgresqlBackup.enable&from=0&size=50&sort=relevance&type=packages&query=postgresql) uses this as well. Maybe it's cleverer to go vial `services.postgresqlBackup` directly.
