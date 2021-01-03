From: "pkern" <pkern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/spamassassin: Avoid network dependency on boot
Date: Sun, 03 Jan 2021 15:59:07 +0000
Message-ID: <103902.c753638064@nixpkgs.nixlore.dev>
In-Reply-To: <103902@nixpkgs.nixlore.dev>
References: <103902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103902#issuecomment-753638064
X-GitHub-Login: pkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais That's a good point. I think I made it work, PTAL. For spamd itself I did not see how you'd properly run it as non-root, though, so the systemd bits do escalation to root for starting and reloading but need to be set to user/group=spamd to ensure proper permissions on the state directory. I tested that initial startup and updates worked fine and did reload spamd without hanging.

While I was on it I also added sa-compile support post-update.
