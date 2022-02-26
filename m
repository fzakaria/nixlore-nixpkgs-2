From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] logrotate service enhancements
Date: Sat, 26 Feb 2022 22:19:39 +0000
Message-ID: <159187.c1052703132@nixpkgs.nixlore.dev>
In-Reply-To: <159187@nixpkgs.nixlore.dev>
References: <159187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159187#issuecomment-1052703132
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unless I'm mistaken, it is effectively on by default due to the btmp/wtmp paths defined for systemd?

Indeed. The goal is also to integrate logrotate more closely with other services, in my case the real reason for wanting to enable it was nginx logs growing out of control -- services producing logs should take care of cleaning them up.
In the default system that does means btmp/wtmp though as you've pointed out.

> As described in more detail in https://github.com/NixOS/nixpkgs/issues/162001 this change adds 60 MB to installation media closures as well as quite some build time (note the root cause isn't this PR per se).

Thanks for bringing this up, I didn't realize logrotate was effectively this big... I've never used the mail sending feature of logrotate myself so didn't even know it had one :/
I'll reply on that ticket separately, I think it deserves some discussion on both regards (install media and not install media)

> wmp/btmp

oh, I was looking at a very old debian for reference which doesn't have the minsize 1M rule. I think it makes sense to add. FWIW fedora does the same (it's rotated in /etc/logrotate.d/wtmp or btmp owned by logrotate package).
I've opened https://github.com/NixOS/nixpkgs/pull/162022 for this.
