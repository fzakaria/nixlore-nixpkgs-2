From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud-notify-push: init at 0.5.0
Date: Sat, 18 Feb 2023 22:44:40 +0000
Message-ID: <201780.c1435785186@nixpkgs.nixlore.dev>
In-Reply-To: <201780@nixpkgs.nixlore.dev>
References: <201780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201780#issuecomment-1435785186
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if this was already mentioned but should we set `services.nextcloud.caching.redis` to true?

That alone is sadly not enough beside that config there is additional setup needed. I already tried to point that here https://github.com/NixOS/nixpkgs/pull/201780#discussion_r1050265272 
On my opinion it's not quite nicely setup-able by the nextcloud module, so that it can be "just used here". A clean solution (on my opinion) would be to have a "enableRedis" option on the nextcloud module level, so that we can just force enable it when notify-push is enabled and in that case we can also require the redid service for startup of notify-push.
