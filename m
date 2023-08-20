From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpd-nftables: init at 2.3.3
Date: Sun, 20 Aug 2023 23:04:17 +0000
Message-ID: <239028.c1685419355@nixpkgs.nixlore.dev>
In-Reply-To: <239028@nixpkgs.nixlore.dev>
References: <239028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239028#issuecomment-1685419355
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, without #207758 there's a problem in that there's no way to restart a systemd service upon another service's reload, so if nftables is reloaded miniupnpd won't know about it and won't re-initialize the table. This problem can be ignored for now, but a potential solution without #207758 is forcing nftables *restart* (rather than reload) if miniupnpd is enabled.

Also, the ordering is defined if priority is different.
