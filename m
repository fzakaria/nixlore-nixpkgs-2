From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: mitigate data loss issues when resuming from hibernate
Date: Mon, 23 Jan 2023 11:39:50 +0000
Message-ID: <208037.c1400206275@nixpkgs.nixlore.dev>
In-Reply-To: <208037@nixpkgs.nixlore.dev>
References: <208037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208037#issuecomment-1400206275
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this should be merged

As far as ZFS is concerned, probably yes. But there may be other concerns about adding another `*Commands` stage to the initrd.

> and backported, it may break a few peoples boot processes 

Personally, I'm firmly against backporting this. This PR _**is**_ breaking, and we'd have no way to communicate it (no release notes) or proper way for people to stall the update (not upgrading the release channel).

> but the other option is to not backport it and risk data-loss

There already is `boot.zfs.allowHibernation` in 22.11. This PR re-enables hibernation (i.e. adds a feature, and doesn't fix a critical bug).
