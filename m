From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/self-deploy: init
Date: Mon, 03 May 2021 19:47:50 +0000
Message-ID: <120940.c831491223@nixpkgs.nixlore.dev>
In-Reply-To: <120940@nixpkgs.nixlore.dev>
References: <120940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120940#issuecomment-831491223
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000: The `self-deploy` service runs hourly by default, so if the first run fails (due to the network not being online), then the first run that succeeds might be as late as an hour after boot.  Rather than optimizing for "time to first (possibly failed) run" we should be optimizing for "time to first successful run" and adding the `network-online.target` helps for the latter criterion.

Yes, `network-online.target` does not completely guarantee that the network is available, but it's still a decent approximation and improves the likelihood of success.
