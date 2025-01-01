From: "azrdev" <azrdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: config is seemingly garbage-collected
Date: Wed, 01 Jan 2025 14:40:14 +0000
Message-ID: <169733.c2567034393@nixpkgs.nixlore.dev>
In-Reply-To: <169733@nixpkgs.nixlore.dev>
References: <169733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169733#issuecomment-2567034393
X-GitHub-Login: azrdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I have the same issue (nixos autoupdated sometimes breaks nextcloud by removing the target of symlink $datadir/config/override.config.php )

> I just got reminded that systemd-tmpfiles needs root-owned parent directories to operate correctly (https://github.com/NixOS/nixpkgs/issues/294588#issuecomment-2190190315). Is that the case for you? Otherwise it may happen that tmpfiles just skips refreshing the config file 🤔

thanks for pointing that out, apparently that's the case:

~~~syslog
➜  ~ journalctl -u systemd-tmpfiles-setup -f
Jan 01 11:32:04 host systemd[1]: Starting Create System Files and Directories...
Jan 01 11:32:04 host systemd-tmpfiles[746]: Detected unsafe path transition /data (owned by 107) → /data/nextcloud (owned by nextcloud) during canonicalization of data/nextcloud.
Jan 01 11:32:04 host systemd-tmpfiles[746]: Detected unsafe path transition /data (owned by 107) → /data/nextcloud (owned by nextcloud) during canonicalization of data/nextcloud.
Jan 01 11:32:04 host systemd-tmpfiles[746]: Detected unsafe path transition /data (owned by 107) → /data/nextcloud (owned by nextcloud) during canonicalization of data/nextcloud/config.
