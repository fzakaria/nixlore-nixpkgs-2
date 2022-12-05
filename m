From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: disable systemd-oomd when enableUnifiedCgroupHierarchy is false
Date: Mon, 05 Dec 2022 20:37:12 +0000
Message-ID: <203596.c1338133657@nixpkgs.nixlore.dev>
In-Reply-To: <203596@nixpkgs.nixlore.dev>
References: <203596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203596#issuecomment-1338133657
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that having this daemon on by default is strange enough, but disabling it automatically when turning on something completely unrelated is a bad violation of the principle of least surprise.
How OOMs are handled should be a clear/conscious decision by the administrator.

If systemd-oomd doesn't work with cgroupsv2 I would have added an assertion: this would also save some unnecessary troubleshooting to someone manually enabling the daemon.
