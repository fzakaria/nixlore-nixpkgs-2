From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/logrotate: enable multiple paths per entry
Date: Wed, 29 Dec 2021 00:08:01 +0000
Message-ID: <152223.c1002330271@nixpkgs.nixlore.dev>
In-Reply-To: <152223@nixpkgs.nixlore.dev>
References: <152223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152223#issuecomment-1002330271
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even erasing everything on boot doesn't get you close enough when some systems have years of uptime... which is bad in itself because no kernel update yes I agree but they still happen quite a bit of everywhere; I think it's orthogonal really. And if you didn't care that it wasn't here, you likely won't care either that it is here.

(I'm the one who brought up wtmp/btmp growing to @ju1m in the first place, thanks for this PR!)

To add a second point in favor of on-by-default, if `services.logrotate.enable` gets enabled by default I'll also add the few other paths I've noticed to the appropriate services (e.g. in services.nginx I'd add /var/log/nginx/*.log), but if it doesn't make it default I don't really see the point as people would likely not benefit from it: either they're enabling it themselves in which case they'll probably have the paths they need added or they don't and nothing happens.
