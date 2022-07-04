From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt/KDE applications segfault on start due to stale qmlcache
Date: Mon, 04 Jul 2022 20:30:50 +0000
Message-ID: <177720.c1174290188@nixpkgs.nixlore.dev>
In-Reply-To: <177720@nixpkgs.nixlore.dev>
References: <177720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177720#issuecomment-1174290188
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drive-by comment about the first post:

> So far I only know of sddm and it was fixed by using tmpfiles to clear out the directory on boot.

I don't think "fixed" is fully true. I found *this* bug exactly due to SDDM segfaulting. Emptying the cache manually using `rm -r` did fix the issue for me. I'm reasonably confident that the bad cache survived multiple reboots. I'm not filing a bug for this now b/c I don't have logs (systemd-tmpfiles is quite quiet without the right env var) and I can't reproduce it (in fact, in my current session `.cache` is empty). I guess the takeaway might be that even the tmpfiles.d workaround is non-trivial.
