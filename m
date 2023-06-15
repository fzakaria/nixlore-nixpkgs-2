From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud27: init
Date: Thu, 15 Jun 2023 18:36:27 +0000
Message-ID: <237736.c1593550583@nixpkgs.nixlore.dev>
In-Reply-To: <237736@nixpkgs.nixlore.dev>
References: <237736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237736#issuecomment-1593550583
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disregard re apcu, that's fine.

But... apparently you'd have to set `extraOptions."memcache.local"` etc because that's a key, not a dereference of an associative PHP array.

I completely missed that because the patches touching this somewhat went under my radar (I've seen the first one briefly, but never had sufficient time to review it). It worked for me fine because I configured that using `nextcloud-occ` (just like the old VM tests do).

Will push a fix, please retry then, that should fix your issue (confirmed that this warning appears when removing all `memcache.*` options from my `config.php`).
