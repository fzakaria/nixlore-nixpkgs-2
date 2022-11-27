From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mastodon: Automatic db backup service
Date: Sun, 27 Nov 2022 22:30:23 +0000
Message-ID: <202180.c1328355922@nixpkgs.nixlore.dev>
In-Reply-To: <202180@nixpkgs.nixlore.dev>
References: <202180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202180#issuecomment-1328355922
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still not sure about adding this. Imo this abstraction is too thin and provides not enough benefits. Why don't we let users use `postgresqlBackup` directly in their config?

Btw the way I understood `postgresqlBackup` is that you use it to write the dump and then use another backup software to take care of the now serialized state of the database. E.g. I use borgbackup, which takes care of deduplication and keeps a configured amount of historic backups.
